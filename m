From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Quick patches
Date: Tue, 11 May 2021 19:08:35 +0000
Message-ID: <122578.rc630450106@nixpkgs.nixlore.dev>
In-Reply-To: <122578.rc630280369@nixpkgs.nixlore.dev>
References: <122578@nixpkgs.nixlore.dev> <122578.rc630280369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122578#discussion_r630450106
X-GitHub-Login: adisbladis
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

This kind of versioning is a common emacs idiom. I'd keep it as-is.
