From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 16:57:08 +0000
Message-ID: <116283.rc593929905@nixpkgs.nixlore.dev>
In-Reply-To: <116283.rc593880962@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.rc593880962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593929905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5823,6 +5826,8 @@ in
>  
>    mcfly = callPackage ../tools/misc/mcfly { };
>  
> +  m2r = python3Packages.callPackage ../tools/text/m2r { };

IIRC if you add python to inputs it is a different python which is very hard to debug.
