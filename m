From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig.hook: rename from zigHook
Date: Thu, 10 Aug 2023 00:56:11 +0000
Message-ID: <248243.rc1289406253@nixpkgs.nixlore.dev>
In-Reply-To: <248243.rc1289401340@nixpkgs.nixlore.dev>
References: <248243@nixpkgs.nixlore.dev> <248243.rc1289401340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248243#discussion_r1289406253
X-GitHub-Login: AndersonTorres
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

Let's pick a common ground:
The Nix packages should set Zig version explicitly, **but** for the end user it is cool to fire a `nix shell .#pkgs zig`.
