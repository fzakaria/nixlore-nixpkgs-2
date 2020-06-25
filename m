From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xara: remove
Date: Thu, 25 Jun 2020 05:55:44 +0000
Message-ID: <91423.rc445322720@nixpkgs.nixlore.dev>
In-Reply-To: <91423.rc445195987@nixpkgs.nixlore.dev>
References: <91423@nixpkgs.nixlore.dev> <91423.rc445195987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91423#discussion_r445322720
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23120,8 +23120,6 @@ in
>      libpng = libpng12;
>    };
>  
> -  xara = callPackage ../applications/graphics/xara { };

> `xara` is also referenced in the following file:
> 
> https://github.com/nixos/nixpkgs/blob/3a44ede7110b47bd8fa8a4dbe027674b0ac81a12/maintainers/scripts/debian-patches.sh#L3-L5

Thanks! I have updated it to your suggested path.
