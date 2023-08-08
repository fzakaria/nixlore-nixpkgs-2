From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Tue, 08 Aug 2023 11:18:43 +0000
Message-ID: <247357.rc1286974471@nixpkgs.nixlore.dev>
In-Reply-To: <247357.rc1286602727@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev> <247357.rc1286602727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#discussion_r1286974471
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -34,55 +35,88 @@ let
> [...]
>      pname = "emacs-mac";
>      version = "28.2";
>      variant = "macport";
> +    rev = "emacs-28.2-mac-9.1";
> +    hash = "sha256-Ne2jQ2nVLNiQmnkkOXVc5AkLVkTpm8pFC7VNY2gQjPE=";
> +  in import ./generic.nix {
> +    inherit pname version variant;
> +

The code is still very legible by humans.
But I will not pursue this now, I am tired of bikeshedding these days.
