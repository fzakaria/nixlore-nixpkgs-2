From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 15:38:08 +0000
Message-ID: <116283.rc593919028@nixpkgs.nixlore.dev>
In-Reply-To: <116283.rc593880962@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.rc593880962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593919028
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


This is a tool written in Python, using Python tools as dependencies and even using Python traditional tools for packaging. This is not a typical "gcc-configure-make" app.

I can't see why not to use `python3Packages.callPackage` here. Is there some deprecation I am not aware?
