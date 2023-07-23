From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch9front: init
Date: Sun, 23 Jul 2023 18:04:59 +0000
Message-ID: <244010.rc1271530368@nixpkgs.nixlore.dev>
In-Reply-To: <244010.rc1271475167@nixpkgs.nixlore.dev>
References: <244010@nixpkgs.nixlore.dev> <244010.rc1271475167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244010#discussion_r1271530368
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetch9front/default.nix b/pkgs/build-support/fetch9front/default.nix
> @@ -0,0 +1,37 @@
> +{ fetchgit, fetchzip, lib }:
> +
> +lib.makeOverridable (
> +  { owner
> +  , repo
> +  , rev
> +  , protocol ? "git"

In theory yes, but the other protocols require git extensions to work. I will remove this argument for the time being.
