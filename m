From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/command-not-found: don't suggest nix-env
Date: Sat, 02 Jan 2021 03:08:16 +0000
Message-ID: <108184.rc550836072@nixpkgs.nixlore.dev>
In-Reply-To: <108184.patch.e4cd9a8f043c@nixpkgs.nixlore.dev>
References: <108184@nixpkgs.nixlore.dev> <108184.patch.e4cd9a8f043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108184#discussion_r550836072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
> @@ -36,16 +36,17 @@
> [...]
> +  nix-shell -p $package
>  EOF
>      }
>  } else {
>      print STDERR <<EOF;
> -The program ‘$program’ is currently not installed. It is provided by
> -several packages. You can install it by typing one of the following:
> +The program ‘$program’ is not in your PATH. It is provided by several packages.

```suggestion
The program '$program' is not in your PATH. It is provided by several packages.
```
