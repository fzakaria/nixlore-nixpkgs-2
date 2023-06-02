From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_evolution:_3.48.2_=E2=86=92_3.48.3?=
Date: Fri, 02 Jun 2023 16:23:30 +0000
Message-ID: <235577.rc1214579194@nixpkgs.nixlore.dev>
In-Reply-To: <235577.patch.c0273733dd1b@nixpkgs.nixlore.dev>
References: <235577@nixpkgs.nixlore.dev> <235577.patch.c0273733dd1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235577#discussion_r1214579194
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution/default.nix
> @@ -44,11 +44,11 @@
>  
>  stdenv.mkDerivation rec {

How about taking the opportunity to edit this file to add a commit and switch to the `finalAttrs` pattern ?

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Please make this change in a new commit.

Cheers.
