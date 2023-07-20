From: "ogoid" <ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Thu, 20 Jul 2023 21:04:25 +0000
Message-ID: <225912.c1644604073@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1644604073
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way a derivation can refer to the driver currently in use?

In my previous example, I realized we can remove the extra path to `/nix/store/fq7vp75q1f1yd5ypd0mxv1c935xl4j2b-nvidia-x11-535.54.03-6.1.38/` if we add a reference to `pkgs.linuxPackages.nvidia_x11` in the derivation. But this depends on the the system using the same nixpkgs version as the flake.
