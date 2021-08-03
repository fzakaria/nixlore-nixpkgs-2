From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: restore subliminal in python3 set
Date: Tue, 03 Aug 2021 05:50:20 +0000
Message-ID: <122853.rc681453746@nixpkgs.nixlore.dev>
In-Reply-To: <122853.patch.6ee84d8df04d@nixpkgs.nixlore.dev>
References: <122853@nixpkgs.nixlore.dev> <122853.patch.6ee84d8df04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122853#discussion_r681453746
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7890,6 +7890,8 @@ in {
>  
>    subdownloader = callPackage ../development/python-modules/subdownloader { };
>  
> +  subliminal = callPackage ../development/python-modules/subliminal { };

it seem to be there in master

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L8435
