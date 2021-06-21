From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: init at 0.15.1
Date: Mon, 21 Jun 2021 06:36:32 +0000
Message-ID: <127625.rc655109828@nixpkgs.nixlore.dev>
In-Reply-To: <127625.rc655102556@nixpkgs.nixlore.dev>
References: <127625@nixpkgs.nixlore.dev> <127625.rc655102556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127625#discussion_r655109828
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1535,6 +1535,8 @@ in
>  
>    gitless = callPackage ../applications/version-management/gitless { python = python3; };
>  
> +  gitlint = python3Packages.callPackage ../tools/misc/gitlint { };

That then makes it only available through python3Packages.gitlint. Since its not a python library shouldn't it stay in all-packages? If not, my bad, I'm not very experienced with the python ecosystem.
