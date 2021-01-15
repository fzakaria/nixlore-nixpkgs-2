From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:43:37 +0000
Message-ID: <109461.rc558429260@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.ca27105b041d@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.ca27105b041d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558429260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7405,8 +7403,6 @@ in {
>  
>    sybil = callPackage ../development/python-modules/sybil { };
>  
> -  symbiflow-fasm = callPackage ../development/python-modules/symbiflow-fasm { };

Can we leave those packages in?
