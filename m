From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Tue, 21 Feb 2023 14:45:35 +0000
Message-ID: <216991.rc1113163804@nixpkgs.nixlore.dev>
In-Reply-To: <216991.rc1111581015@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev> <216991.rc1111581015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#discussion_r1113163804
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
> @@ -0,0 +1,85 @@
> [...]
> +, gcc9Stdenv
> +, fetchurl
> +, fetchFromGitHub
> +, fixDarwinDylibNames
> +}:
> +
> +let
> +  stdenv = gcc9Stdenv;

We had a patch that fixed the build for 2020.3. It works fine and is accepted by the upstream. Why do you want to change that?
