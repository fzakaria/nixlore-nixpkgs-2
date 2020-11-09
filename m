From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-effects: v1.6-1 -> v1.6-2
Date: Mon, 09 Nov 2020 11:48:30 +0000
Message-ID: <103112.rc519749442@nixpkgs.nixlore.dev>
In-Reply-To: <103112.patch.d20e678cae5c@nixpkgs.nixlore.dev>
References: <103112@nixpkgs.nixlore.dev> <103112.patch.d20e678cae5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103112#discussion_r519749442
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
> @@ -6,13 +6,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "swaylock-effects";
> -  version = "v1.6-1";
> +  version = "v1.6-2";

Just a note: We don’t usually include the `v` in `version`, but that’s not changing on this patch so we don’t need to block on it.
