From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Quick patches
Date: Wed, 12 May 2021 03:20:37 +0000
Message-ID: <122578.rc630696992@nixpkgs.nixlore.dev>
In-Reply-To: <122578.rc630280369@nixpkgs.nixlore.dev>
References: <122578@nixpkgs.nixlore.dev> <122578.rc630280369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122578#discussion_r630696992
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix b/pkgs/applications/editors/emacs-modes/sunrise-commander/default.nix
> @@ -1,30 +1,42 @@
> [...]
> +, emacs
> +}:
>  
> -stdenv.mkDerivation {
> -  name = "sunrise-commander-6r435";
> +stdenv.mkDerivation rec {
> +  pname = "sunrise-commander";
> +  version = "0.0.0-unstable=2021-04-23";

@adisbladis are you talking about the old format?

How is this versioning obtained?

On the other hand, Sunrise Commander is not on MELPA, and its Github page has no release, only the raw tree.
