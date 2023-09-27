From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Add pkg test for rendering
Date: Wed, 27 Sep 2023 02:50:59 +0000
Message-ID: <245613.rc1337985043@nixpkgs.nixlore.dev>
In-Reply-To: <245613.rc1336331964@nixpkgs.nixlore.dev>
References: <245613@nixpkgs.nixlore.dev> <245613.rc1336331964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245613#discussion_r1337985043
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -15,6 +15,9 @@
>  , potrace
>  , openxr-loader
>  , embree, gmp, libharu
> +, blender

Ah yes that works; [force-pushed](https://github.com/NixOS/nixpkgs/compare/a4290c69196315e013f98af52eb987b3d081696e..5dda359560984eb0f9e2598b76e41246c11efb8c). I used `finalAttrs` since a quick grep for it vs `self` showed far more instances of the former. Let me know if you’d like me to change to `self`, though.
