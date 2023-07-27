From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Thu, 27 Jul 2023 02:56:07 +0000
Message-ID: <245433.rc1275678104@nixpkgs.nixlore.dev>
In-Reply-To: <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.patch.43b997dc30a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1275678104
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -18,37 +18,14 @@
>  , lz4
>  , recastnavigation
>  , VideoDecodeAcceleration
> +, libyamlcpp

libyamlcpp is an alias for `yaml-cpp`.
