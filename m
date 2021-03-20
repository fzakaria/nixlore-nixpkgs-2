From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashfocus: init at 2.2.2 & pythonPackages.xpybutil: init at 0.0.6
Date: Sat, 20 Mar 2021 13:10:37 +0000
Message-ID: <95757.rc598110145@nixpkgs.nixlore.dev>
In-Reply-To: <95757.rc597996079@nixpkgs.nixlore.dev>
References: <95757@nixpkgs.nixlore.dev> <95757.rc597996079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95757#discussion_r598110145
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

https://github.com/NixOS/nixpkgs/pull/117027
