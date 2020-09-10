From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Thu, 10 Sep 2020 01:58:01 +0000
Message-ID: <97517.rc486017087@nixpkgs.nixlore.dev>
In-Reply-To: <97517.patch.28ede7500e63@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev> <97517.patch.28ede7500e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#discussion_r486017087
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1309,6 +1309,8 @@ in {
>  
>    cram = callPackage ../development/python-modules/cram { };
>  
> +  crate = callPackage ../development/python-modules/crate { };
> +
>    crashtest = callPackage ../development/python-modules/crashtest { };

t comes after s
```suggestion
  crashtest = callPackage ../development/python-modules/crashtest { };

  crate = callPackage ../development/python-modules/crate { };
```
