From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-modules: inconsistent kernel versions: 5.15.z for 5.18.z
Date: Wed, 01 Jun 2022 23:04:56 +0000
Message-ID: <175776.c1144228213@nixpkgs.nixlore.dev>
In-Reply-To: <175776@nixpkgs.nixlore.dev>
References: <175776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175776#issuecomment-1144228213
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other modules are usually defined in `pkgs/top-level/linux-kernels.nix`. Example: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/webcam/facetimehd.nix#L35
