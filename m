From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth-pro: Avoid dragging in stdenv
Date: Sun, 23 Apr 2023 18:58:34 +0000
Message-ID: <227793.rc1174628023@nixpkgs.nixlore.dev>
In-Reply-To: <227793.rc1174608485@nixpkgs.nixlore.dev>
References: <227793@nixpkgs.nixlore.dev> <227793.rc1174608485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227793#discussion_r1174628023
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
> @@ -80,7 +80,7 @@ mkDerivation rec {
>      mkdir $out
>      mv usr/* $out/
>      rmdir usr
> -    mv * $out/
> +    mv etc opt $out/

Good idea, done.
