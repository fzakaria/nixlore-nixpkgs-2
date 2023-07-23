From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch9front: init
Date: Sun, 23 Jul 2023 16:14:25 +0000
Message-ID: <244010.rc1271475167@nixpkgs.nixlore.dev>
In-Reply-To: <244010.patch.db097eb3b5b8@nixpkgs.nixlore.dev>
References: <244010@nixpkgs.nixlore.dev> <244010.patch.db097eb3b5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244010#discussion_r1271475167
X-GitHub-Login: SuperSandro2000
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

Can this be anything other than git?
