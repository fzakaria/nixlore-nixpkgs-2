From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Thu, 23 Mar 2023 09:46:23 +0000
Message-ID: <219815.rc1145928834@nixpkgs.nixlore.dev>
In-Reply-To: <219815.rc1139620893@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.rc1139620893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1145928834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "open-mmlab";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-EVu6D6rTeebTKFCMNIbgQpvBS52TKk3vy2ReReJ9VQE=";
> +  };
> +
> +  torch-deps = if cudaSupport then [ torch-bin torchvision-bin ] else [ torch torchvision ];

If someone might do that, they can always overwrite the torch input to this package
