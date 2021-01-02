From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/command-not-found: don't suggest nix-env
Date: Sat, 02 Jan 2021 03:08:07 +0000
Message-ID: <108184.rc550836057@nixpkgs.nixlore.dev>
In-Reply-To: <108184.patch.e4cd9a8f043c@nixpkgs.nixlore.dev>
References: <108184@nixpkgs.nixlore.dev> <108184.patch.e4cd9a8f043c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108184#discussion_r550836057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
> @@ -36,16 +36,17 @@
>          exec("nix-shell", "-p", $package, "--run", shell_quote("exec", @ARGV));
>      } else {
>          print STDERR <<EOF;
> -The program ‘$program’ is currently not installed. You can install it by typing:
> -  nix-env -iA nixos.$package
> +The program ‘$program’ is not in your PATH. You can make it available in a

```suggestion
The program '$program' is not in your PATH. You can make it available in a
```
