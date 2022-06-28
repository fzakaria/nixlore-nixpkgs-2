From: "tek" <tek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install nvidia-driver libraries needed by Proton to support DLSS
Date: Tue, 28 Jun 2022 17:05:13 +0000
Message-ID: <179355.rc908742860@nixpkgs.nixlore.dev>
In-Reply-To: <179355.rc908602507@nixpkgs.nixlore.dev>
References: <179355@nixpkgs.nixlore.dev> <179355.rc908602507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179355#discussion_r908742860
X-GitHub-Login: tek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -119,6 +119,10 @@ installPhase() {
>              fi
>          fi
>  
> +        # Install libraries needed by Proton to support DLSS
> +        mkdir -p $i/lib/nvidia/wine
> +        cp -p nvngx.dll _nvngx.dll $i/lib/nvidia/wine/

ah yes! I simply copied a random line from the code above :slightly_smiling_face:
