From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avy: 2017.10.16 -> cav19
Date: Sun, 20 Sep 2020 14:14:16 +0000
Message-ID: <98239.rc491695540@nixpkgs.nixlore.dev>
In-Reply-To: <98239.rc491526369@nixpkgs.nixlore.dev>
References: <98239@nixpkgs.nixlore.dev> <98239.rc491526369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98239#discussion_r491695540
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/avy/default.nix b/pkgs/applications/science/logic/avy/default.nix
> @@ -1,13 +1,13 @@
>  { stdenv, fetchgit, cmake, zlib, boost }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "avy";
> -  version = "2017.10.16";
> +  version = "cav19";

But not for something this small, where my manual squash would end up with a single commit anyway. I'm all for logically structured commits for larger changes.
But my preferred workflow is usually:
- initial version of PR
- address comments in individual commits
- rebase/squash right before merging (if multiple commits are needed do it manually, if one is sufficient, just use the GitHub UI)

Though I'm not going to argue much over such detail. I've squashed & pushed.
