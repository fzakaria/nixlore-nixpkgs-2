From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird evaluation behavior with nvidia driver and broken kernels
Date: Mon, 22 May 2023 11:51:40 +0000
Message-ID: <232303.c1557080244@nixpkgs.nixlore.dev>
In-Reply-To: <232303@nixpkgs.nixlore.dev>
References: <232303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232303#issuecomment-1557080244
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce with `NIXPKGS_ALLOW_UNFREE=1 nix build -A linuxKernel.packages.linux_5_4_hardened.nvidia_x11` (fails as expected), so I guess it's a flakes related issue then?
