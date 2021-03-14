From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 21:45:59 +0000
Message-ID: <116283.rc593965867@nixpkgs.nixlore.dev>
In-Reply-To: <116283.rc593880962@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.rc593880962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593965867
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5823,6 +5826,8 @@ in
>  
>    mcfly = callPackage ../tools/misc/mcfly { };
>  
> +  m2r = python3Packages.callPackage ../tools/text/m2r { };

This is also standard in QT packages. I still remember when I updated openshot.
