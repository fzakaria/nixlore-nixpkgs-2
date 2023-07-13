From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 20:38:08 +0000
Message-ID: <228973.rc1263032758@nixpkgs.nixlore.dev>
In-Reply-To: <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1263032758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/default.nix b/pkgs/games/betterspades/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +      mkdir -p -- bin
> +      mv -- client bin/.betterspades-wrapped
> +      mkdir -p -- share/data
> +      mv -- fonts/ kv6/ png/ wav/ share/data
> +      mkdir -p -- share/icons/hicolor/256x256/apps
> +      cp -- "${icon}" share/icons/hicolor/256x256/apps/betterspades.png
> +      cp -- "${src}/resources/config.ini" share/data/config.ini
> +      cp -- ${./wrapper.sh} bin/betterspades

All the -- are not required
