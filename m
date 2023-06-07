From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.7.0 -> 1.8.0
Date: Wed, 07 Jun 2023 13:59:35 +0000
Message-ID: <236384.rc1221652596@nixpkgs.nixlore.dev>
In-Reply-To: <236384.patch.a1768a41da3b@nixpkgs.nixlore.dev>
References: <236384@nixpkgs.nixlore.dev> <236384.patch.a1768a41da3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236384#discussion_r1221652596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -6,19 +6,19 @@
>  
>  stdenv.mkDerivation rec {

A nice to have would be to use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

It would be nice to do it within this PR (in a new commit), but if you don't want to do it, it's ok ;)
