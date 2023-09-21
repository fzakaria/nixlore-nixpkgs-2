From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vpcs: 0.8.2 -> 0.8.3, enable darwin support
Date: Thu, 21 Sep 2023 20:30:38 +0000
Message-ID: <256458.rc1333570565@nixpkgs.nixlore.dev>
In-Reply-To: <256458.patch.058b5e4f2054@nixpkgs.nixlore.dev>
References: <256458@nixpkgs.nixlore.dev> <256458.patch.058b5e4f2054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256458#discussion_r1333570565
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vpcs/default.nix b/pkgs/applications/virtualization/vpcs/default.nix
> @@ -1,16 +1,18 @@
> [...]
>      owner = "GNS3";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-joEXRMtNZMQumkYDX1gdpGAV+XdNKiAMj3dh1GZxeqc=";
> +    hash = "sha256-OKi4sC4fmKtkJkkpHZ6OfeIDaBafVrJXGXh1R6gLPFY=";
>    };
>  
> +  buildInputs = [ gcc ];

Why is `gcc` required as a non-native build input on darwin?
