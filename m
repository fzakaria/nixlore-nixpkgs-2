From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enyo-doom: update license
Date: Sat, 28 Nov 2020 19:38:23 +0000
Message-ID: <101410.rc532098197@nixpkgs.nixlore.dev>
In-Reply-To: <101410.rc531300578@nixpkgs.nixlore.dev>
References: <101410@nixpkgs.nixlore.dev> <101410.rc531300578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101410#discussion_r532098197
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enyo-doom/default.nix b/pkgs/games/enyo-doom/default.nix
> @@ -20,7 +20,7 @@ mkDerivation rec {
>    meta = {
>      homepage = "https://gitlab.com/sdcofer70/enyo-doom";
>      description = "Frontend for Doom engines";
> -    license = stdenv.lib.licenses.gpl2;
> +    license = stdenv.lib.licenses.gpl3;

Ah, looks like it's gpl3plus judging by the source headers. I'll update this.
