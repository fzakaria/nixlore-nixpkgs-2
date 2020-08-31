From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Electron updates
Date: Mon, 31 Aug 2020 22:18:04 +0000
Message-ID: <96871.rc480429925@nixpkgs.nixlore.dev>
In-Reply-To: <96871.patch.1c10ce66c5a1@nixpkgs.nixlore.dev>
References: <96871@nixpkgs.nixlore.dev> <96871.patch.1c10ce66c5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96871#discussion_r480429925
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

can we put this in `generic.nix`? then u can just inherit it here. I think you'll have to turn that attr set in `generic.nix` recursive with `rec` `rec { ...`
