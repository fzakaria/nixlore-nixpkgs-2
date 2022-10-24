From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-publish: init at 1.8.1
Date: Mon, 24 Oct 2022 08:17:46 +0000
Message-ID: <190309.rc1003010143@nixpkgs.nixlore.dev>
In-Reply-To: <190309.rc995681437@nixpkgs.nixlore.dev>
References: <190309@nixpkgs.nixlore.dev> <190309.rc995681437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190309#discussion_r1003010143
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-publish/default.nix b/pkgs/applications/version-management/git-and-tools/git-publish/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, python, perl, fetchFromGitHub }:
> +stdenv.mkDerivation rec {

The thing is: I prefer the style that I wrote. As long as we don't have a rule saying what the preferred variant is to resolve matters of pure opinion like this, I don't think it makes sense to have these discussions.

I'm grateful for your reviews that bring my attention to useful things like `installManPage` -- I think we can all agree that using abstractions like this where they exist makes sense.

But things that are matters of pure opinion, like this blank line here, are a waste of time. I'd appreciate if you could limit yourself to the actually useful things -- or policies that are actually written somewhere, so i don't have to guess what "SuperSandro2000-conforming style" is -- in future reviews of my code.
