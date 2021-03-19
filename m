From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashfocus: init at 2.2.2 & pythonPackages.xpybutil: init at 0.0.6
Date: Fri, 19 Mar 2021 22:00:03 +0000
Message-ID: <95757.rc597996079@nixpkgs.nixlore.dev>
In-Reply-To: <95757.patch.a7b0c1e9ec12@nixpkgs.nixlore.dev>
References: <95757@nixpkgs.nixlore.dev> <95757.patch.a7b0c1e9ec12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95757#discussion_r597996079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1917,6 +1917,8 @@ in
>  
>    fuzzel = callPackage ../applications/misc/fuzzel { };
>  
> +  flashfocus = python3Packages.callPackage ../misc/flashfocus { };

Don't use `python3Packages.callPackage` in `all-packages.nix`!
Can someone please fix that?
