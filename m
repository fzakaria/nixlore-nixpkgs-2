From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Mon, 24 Aug 2020 11:59:23 +0000
Message-ID: <95863.rc475547981@nixpkgs.nixlore.dev>
In-Reply-To: <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev> <95863.patch.975ec901f649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#discussion_r475547981
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9922,6 +9922,8 @@ in
>    };
>    purePackages = recurseIntoAttrs (callPackage ./pure-packages.nix {});
>  
> +  pylode = python3Packages.callPackage ../misc/pylode { };
> +

These are loosely sorted by directory. Your package probably doesn't belong here with the rest of the native python packages. Look for a place in the range of lines 15000+
