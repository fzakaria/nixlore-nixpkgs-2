From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astrometry.net: init at 0.94
Date: Thu, 11 Jan 2024 16:46:29 +0000
Message-ID: <225856.rc1449133114@nixpkgs.nixlore.dev>
In-Reply-To: <225856.rc1245894947@nixpkgs.nixlore.dev>
References: <225856@nixpkgs.nixlore.dev> <225856.rc1245894947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225856#discussion_r1449133114
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -266,6 +266,8 @@ with pkgs;
>  
>    astrolog = callPackage ../applications/science/astronomy/astrolog { };
>  
> +  astrometry.net = callPackage ../applications/science/astronomy/astrometry.net { };

Done!
Aslo moved to pkgs/by-name and using finalAttrs
