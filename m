From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: 5.0.2 -> 5.0.3
Date: Wed, 07 Jun 2023 18:12:56 +0000
Message-ID: <235198.rc1221991452@nixpkgs.nixlore.dev>
In-Reply-To: <235198.patch.3085e2422581@nixpkgs.nixlore.dev>
References: <235198@nixpkgs.nixlore.dev> <235198.patch.3085e2422581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235198#discussion_r1221991452
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -9,11 +9,11 @@ let
>    };
>  in stdenv.mkDerivation rec {

I know that what I'm going to ask is out of the scope of the this PR but do you think you could use the `finalAttrs` pattern here?

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
