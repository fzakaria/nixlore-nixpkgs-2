From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 16:18:31 +0000
Message-ID: <212795.rc1167040449@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166727233@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166727233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1167040449
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -160,6 +160,20 @@ in {
>        };
>      } ./setuptools-check-hook.sh) {};
>  
> +    setuptoolsRustBuildHook = callPackage ({ makePythonHook, setuptools-rust, rust }:

doesn't seem like a issue here, it's just using rust(the attrset(notderivation) containing functions and packages) for the functions
