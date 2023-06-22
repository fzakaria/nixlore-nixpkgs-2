From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 22 Jun 2023 09:00:25 +0000
Message-ID: <238777.rc1238227923@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237009932@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237009932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1238227923
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -384,6 +384,8 @@ in {
>  
>      v4l2loopback = callPackage ../os-specific/linux/v4l2loopback { };
>  
> +    esdm_es = callPackage ../os-specific/linux/esdm_es {};

@SuperSandro2000 I don't really understand this suggestion. Package names are supposed to follow upstream: https://nixos.org/manual/nixpkgs/stable/#sec-package-naming Am I missing something here?
