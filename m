From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.packageurl-python: init at 0.9.4
Date: Sun, 14 Mar 2021 19:18:07 +0000
Message-ID: <116325.rc593947424@nixpkgs.nixlore.dev>
In-Reply-To: <116325.rc593946638@nixpkgs.nixlore.dev>
References: <116325@nixpkgs.nixlore.dev> <116325.rc593946638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116325#discussion_r593947424
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4809,6 +4809,8 @@ in {
>  
>    oyaml = callPackage ../development/python-modules/oyaml { };
>  
> +  packageurl = callPackage ../development/python-modules/packageurl-python { };

> Didn't know that. I would say @rmcgibbo was wrong there, but maybe @SuperSandro2000, @FRidh, or @jonringer have an opinion on that. I thought the attribute name should always match `pname`.

Personally I don't care what it is called but you should all make up your mind :-)
