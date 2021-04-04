From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor julia 1.6
Date: Sun, 04 Apr 2021 19:57:25 +0000
Message-ID: <118483.rc606846997@nixpkgs.nixlore.dev>
In-Reply-To: <118483.rc606845639@nixpkgs.nixlore.dev>
References: <118483@nixpkgs.nixlore.dev> <118483.rc606845639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118483#discussion_r606846997
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/precompile_succeeded.patch b/pkgs/development/compilers/julia/precompile_succeeded.patch
> @@ -0,0 +1,156 @@
> +{ fetchzip, fetchFromGitHub, lib, pkgs, stdenv

I am currently traveling so I didn't have time to compare this with the other pull request. I was thinking maybe bits and bobs of this one might be still useful to someone.
