From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 20:30:02 +0000
Message-ID: <205351.rc1044821322@nixpkgs.nixlore.dev>
In-Reply-To: <205351.patch.0967da575d55@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.patch.0967da575d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1044821322
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -41,7 +41,6 @@
>  , zlib
>  
>    # CUDA flags:
> -, cudaCapabilities ? [ "sm_35" "sm_50" "sm_60" "sm_70" "sm_75" "compute_80" ]

Same as comment above re removing per-package customization
