From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/command-not-found: don't suggest nix-env
Date: Sat, 02 Jan 2021 04:04:42 +0000
Message-ID: <108184.rc550839950@nixpkgs.nixlore.dev>
In-Reply-To: <108184.rc550836072@nixpkgs.nixlore.dev>
References: <108184@nixpkgs.nixlore.dev> <108184.rc550836072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108184#discussion_r550839950
X-GitHub-Login: lovesegfault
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

Addressed in a separate commit.
