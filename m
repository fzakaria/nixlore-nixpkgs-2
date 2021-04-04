From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor julia 1.6
Date: Sun, 04 Apr 2021 19:59:12 +0000
Message-ID: <118483.rc606847235@nixpkgs.nixlore.dev>
In-Reply-To: <118483.rc606845639@nixpkgs.nixlore.dev>
References: <118483@nixpkgs.nixlore.dev> <118483.rc606845639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118483#discussion_r606847235
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/precompile_succeeded.patch b/pkgs/development/compilers/julia/precompile_succeeded.patch
> @@ -0,0 +1,156 @@
> +{ fetchzip, fetchFromGitHub, lib, pkgs, stdenv

No rush! I just meant that this doesn't look like a patch file. It looks more like the 1.6.nix file from this PR, but perhaps I'm missing something!
