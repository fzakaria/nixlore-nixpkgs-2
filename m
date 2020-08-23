From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.5.0 -> 1.6.0
Date: Sun, 23 Aug 2020 22:20:47 +0000
Message-ID: <96121.rc475274253@nixpkgs.nixlore.dev>
In-Reply-To: <96121.patch.9d7a579b2e8f@nixpkgs.nixlore.dev>
References: <96121@nixpkgs.nixlore.dev> <96121.patch.9d7a579b2e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96121#discussion_r475274253
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24383,6 +24383,11 @@ in
>      cudatoolkit = cudatoolkit_10_2;
>    };
>  
> +  katagoCPU = katago.override {
> +    gpuEnabled = false;
> +    eigen = eigen;

This seems useless...
