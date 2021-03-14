From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 10:55:25 +0000
Message-ID: <116283.rc593880962@nixpkgs.nixlore.dev>
In-Reply-To: <116283.patch.a6ada3b655b7@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.patch.a6ada3b655b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593880962
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5823,6 +5826,8 @@ in
>  
>    mcfly = callPackage ../tools/misc/mcfly { };
>  
> +  m2r = python3Packages.callPackage ../tools/text/m2r { };

Avoid using the `callPackage` from another scope. Instead, pass in `python3` or `python3Packages`.
