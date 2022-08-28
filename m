From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: add 4.11
Date: Sun, 28 Aug 2022 21:23:32 +0000
Message-ID: <188650.rc956783531@nixpkgs.nixlore.dev>
In-Reply-To: <188650.patch.b6e861e418a0@nixpkgs.nixlore.dev>
References: <188650@nixpkgs.nixlore.dev> <188650.patch.b6e861e418a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188650#discussion_r956783531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34634,9 +34634,10 @@ with pkgs;
> [...]
>  
>    inherit (callPackages ../applications/science/logic/z3 { python = python2; })
> +    z3_4_11
>      z3_4_8
>      z3_4_7;
> -  z3 = z3_4_8;
> +  z3 = z3_4_11;
>    z3_4_4_0 = callPackage ../applications/science/logic/z3/4.4.0.nix {

or 4.4.0?
