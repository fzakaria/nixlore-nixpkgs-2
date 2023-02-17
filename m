From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: add callFile to make it more convenient to call files
Date: Fri, 17 Feb 2023 10:45:18 +0000
Message-ID: <215751.rc1109612225@nixpkgs.nixlore.dev>
In-Reply-To: <215751.patch.e277984d0b84@nixpkgs.nixlore.dev>
References: <215751@nixpkgs.nixlore.dev> <215751.patch.e277984d0b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215751#discussion_r1109612225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -25,7 +25,6 @@
>  , langJit
>  }:
>  
> -assert cloog != null -> lib.versionOlder version "5";

Always happy to see those asserts being removed.
