From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemrb: 0.8.7 -> 0.9.0
Date: Mon, 21 Jun 2021 10:10:50 +0000
Message-ID: <127631.rc655248398@nixpkgs.nixlore.dev>
In-Reply-To: <127631.patch.3265a683afa2@nixpkgs.nixlore.dev>
References: <127631@nixpkgs.nixlore.dev> <127631.patch.3265a683afa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127631#discussion_r655248398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gemrb/default.nix b/pkgs/games/gemrb/default.nix
> @@ -1,32 +1,71 @@
> [...]
> +, freetype
> +, libGL
> +, libiconv
> +, libpng
> +, libvlc
> +, libvorbis
> +, openal
> +, python2 # 0.9.0 crashes after character generation with py3, so stick to py2 for now

Is there an upstream issue about this you can link? We want to get rid of python2 rather sooner than later.
