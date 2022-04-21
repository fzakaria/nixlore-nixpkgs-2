From: "shivamkakkar" <shivamkakkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: update raspberrypi packages
Date: Thu, 21 Apr 2022 20:47:58 +0000
Message-ID: <167474.rc855581611@nixpkgs.nixlore.dev>
In-Reply-To: <167474.patch.4cb5e8a91483@nixpkgs.nixlore.dev>
References: <167474@nixpkgs.nixlore.dev> <167474.patch.4cb5e8a91483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167474#discussion_r855581611
X-GitHub-Login: shivamkakkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
> @@ -1,13 +1,15 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "raspberrypi";
> +    repo = "firmware";
> +    rev = version;
> +    hash = "sha256-TxlpHPEJAtVJTtDghuJpx2mLjEPiKkcAr7S9Cd/cocE=";
>    };
>  
>    nativeBuildInputs = [ unzip ];

unzip not needed with fetchFromGitHub
