From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82Extensions.redis: 5.3.7 -> 6.0.1
Date: Sun, 01 Oct 2023 17:52:20 +0000
Message-ID: <258446.rc1342167301@nixpkgs.nixlore.dev>
In-Reply-To: <258446.patch.940516dfa53f@nixpkgs.nixlore.dev>
References: <258446@nixpkgs.nixlore.dev> <258446.patch.940516dfa53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258446#discussion_r1342167301
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
> @@ -10,7 +10,7 @@ in buildPecl {
>      repo = "phpredis";
>      owner = "phpredis";
>      rev = version;
> -    sha256 = "sha256-Cc9Mtx28j3kpyV8Yq+JSYQt5XQnELaVjuUbkkbG45kw=";
> +    sha256 = "sha256-0by0TC4TNFIzgMjoyuJG4EavMhkYqmn8TtRaVmgepfc=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
