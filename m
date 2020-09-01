From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Electron updates
Date: Tue, 01 Sep 2020 15:15:16 +0000
Message-ID: <96871.rc481221959@nixpkgs.nixlore.dev>
In-Reply-To: <96871.rc480429925@nixpkgs.nixlore.dev>
References: <96871@nixpkgs.nixlore.dev> <96871.rc480429925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96871#discussion_r481221959
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10401,8 +10401,8 @@ in
>    aws-adfs = with python3Packages; toPythonApplication aws-adfs;
>  
>    inherit (callPackages ../development/tools/electron { })
> -    electron_3 electron_4 electron_5 electron_6 electron_7 electron_8 electron_9;
> -  electron = electron_9;
> +    electron_3 electron_4 electron_5 electron_6 electron_7 electron_8 electron_9 electron_10;
> +  electron = electron_10;

@prusnak I pushed it https://github.com/NixOS/nixpkgs/pull/96871/commits/a079657f2041a1e7864c0a4e60812e7a72f59ccd
