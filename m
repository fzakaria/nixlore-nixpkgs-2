From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig.hook: rename from zigHook
Date: Thu, 10 Aug 2023 00:49:50 +0000
Message-ID: <248243.rc1289401340@nixpkgs.nixlore.dev>
In-Reply-To: <248243.patch.aa3a3ed33e1a@nixpkgs.nixlore.dev>
References: <248243@nixpkgs.nixlore.dev> <248243.patch.aa3a3ed33e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248243#discussion_r1289401340
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/poop/default.nix b/pkgs/tools/misc/poop/default.nix
> @@ -2,7 +2,7 @@
>  , stdenv
>  , fetchFromGitHub
>  , fetchpatch
> -, zigHook
> +, zig

My experience so far is teaching me that there is not going to be a forwards-compatible Zig introduced any time soon

Maybe these should all be explicit versions so that we don't have to change N packages the next time Zig has a release and we want to change the default Zig version. Maybe to put it another way ... Maybe there's no value yet in having a "default version" of Zig
