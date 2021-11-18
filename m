From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app-enhanced: init at 2.0.16-5
Date: Thu, 18 Nov 2021 18:46:13 +0000
Message-ID: <146520.rc752528678@nixpkgs.nixlore.dev>
In-Reply-To: <146520.patch.42cc440eedad@nixpkgs.nixlore.dev>
References: <146520@nixpkgs.nixlore.dev> <146520.patch.42cc440eedad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146520#discussion_r752528678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33694,4 +33694,6 @@ with pkgs;
>    };
>  
>    zthrottle = callPackage ../tools/misc/zthrottle { };
> +
> +  notion-app-enhanced = callPackage ../applications/office/notion-app-enhanced { };

Please sort the entry into a fitting place.
