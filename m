From: "smunix" <smunix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_{legacy340,legacy470}: add patches for recent kernels
Date: Thu, 21 Sep 2023 11:25:04 +0000
Message-ID: <255749.c1729374950@nixpkgs.nixlore.dev>
In-Reply-To: <255749@nixpkgs.nixlore.dev>
References: <255749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255749#issuecomment-1729374950
X-GitHub-Login: smunix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae - could this patch have caused the error below? 

> error: hash mismatch in fixed-output derivation '/nix/store/cv6w2d9sw53vy678jdh4rapb8s70kixl-nvidia-470xx-fix-linux-6.6.patch.drv':
         specified: sha256-pOYlL5wYfeJsq9EX8zhn/CkNm4ZocNSns5N5pAuIuow=
            got:    sha256-gdV+a+JFzQX8MzRz9eb4gVbnOfTWN+Ds9sOeyIBN5y0=
error: 1 dependencies of derivation '/nix/store/915qs8fgfcz1rwdbclkmx6wfagzzcsly-nvidia-x11-470.199.02-6.1.54.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9d76z1av5nv6dm1rchsdaznpy3wqnc51-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d08d7q8rm4iwzbvmfaiv6aglf7pqfafh-linux-6.1.54-modules.drv' failed to build
