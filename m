From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Thu, 16 Mar 2023 15:35:35 +0000
Message-ID: <192465.rc1138896064@nixpkgs.nixlore.dev>
In-Reply-To: <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev> <192465.patch.86eb24108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#discussion_r1138896064
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27134,6 +27134,8 @@ with pkgs;
>    untie = callPackage ../os-specific/linux/untie { };
>  
>    upower = callPackage ../os-specific/linux/upower { };
> +  
> +  upscaly = callPackage ../applications/video/upscaly { };

Typo: upscayl
