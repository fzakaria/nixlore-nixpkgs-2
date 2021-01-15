From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:57:15 +0000
Message-ID: <109461.rc558437571@nixpkgs.nixlore.dev>
In-Reply-To: <109461.rc558429260@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.rc558429260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558437571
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

And yes, of all the packages, only `textx` seemed more generally useful at a glance. I could be convinced of others though, but that one I think could be added (that said I'm not sure how popular it actually *is*...)
