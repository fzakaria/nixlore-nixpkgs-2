From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:51:57 +0000
Message-ID: <109461.rc558434394@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558429260@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558429260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558434394
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7405,8 +7403,6 @@ in {
>  
>    sybil = callPackage ../development/python-modules/sybil { };
>  
> -  symbiflow-fasm = callPackage ../development/python-modules/symbiflow-fasm { };

No. Please read my actual motivation beforehand, since you seemed to have missed it (I linked it in the PR description). Individual packages like `symbiflow-fasm` can go elsewhere (e.g. in my proposed separate repository, or NUR), and if  CajuM/Mihai wants to re-add some of the low-maintenance packages to upstream nixpkgs, I *might not be opposed to that, on a case by case basis.*

In general, I'm not convinced of the merit of these packages, all other technical considerations aside. So I'm not inclined to leave them.
