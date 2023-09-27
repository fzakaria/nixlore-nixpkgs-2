From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Add pkg test for rendering
Date: Wed, 27 Sep 2023 02:15:06 +0000
Message-ID: <245613.rc1337961972@nixpkgs.nixlore.dev>
In-Reply-To: <245613.rc1336331964@nixpkgs.nixlore.dev>
References: <245613@nixpkgs.nixlore.dev> <245613.rc1336331964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245613#discussion_r1337961972
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -15,6 +15,9 @@
>  , potrace
>  , openxr-loader
>  , embree, gmp, libharu
> +, blender

My apologies, can you try `self.finalPackage`?
