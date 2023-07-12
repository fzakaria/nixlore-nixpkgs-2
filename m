From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] txr: 288 -> 289
Date: Wed, 12 Jul 2023 14:45:31 +0000
Message-ID: <242583.rc1261290571@nixpkgs.nixlore.dev>
In-Reply-To: <242583.patch.f635f4d32bbb@nixpkgs.nixlore.dev>
References: <242583@nixpkgs.nixlore.dev> <242583.patch.f635f4d32bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242583#discussion_r1261290571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/txr/default.nix b/pkgs/tools/text/txr/default.nix
> @@ -69,5 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.bsd2;
>      maintainers = with lib.maintainers; [ AndersonTorres dtzWill ];
>      platforms = lib.platforms.all;
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

meta.broken should be accompanied with a comment
