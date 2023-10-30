From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Mon, 30 Oct 2023 01:56:30 +0000
Message-ID: <259855.rc1375589681@nixpkgs.nixlore.dev>
In-Reply-To: <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1375589681
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -10,21 +10,49 @@ let
> [...]
> +
> +  buildInputs = (with pkgs; [
> +      fontconfig
> +      zlib
> +      freetype
> +      gtk3
> +      alsa-lib
> +    ]) ++ (with pkgs.xorg; [

Do not use `pkgs.xorg`.
