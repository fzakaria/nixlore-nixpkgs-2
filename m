From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `legacyPackages.x86_64-linux.pkgsCross.raspberryPi.tailscale` fails to build (go-1.18.2 fails, even though it builds in other situations?)
Date: Wed, 25 May 2022 19:23:49 +0000
Message-ID: <174569.c1137763479@nixpkgs.nixlore.dev>
In-Reply-To: <174569@nixpkgs.nixlore.dev>
References: <174569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174569#issuecomment-1137763479
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the go failing is `build -> host`
(`pkgsCross.raspberryPi.pkgsBuildHost.go_1_18`) 

while `pkgsCross.raspberryPi.go_1_18` is `host -> target`
(`pkgsCross.raspberryPi.pkgsHostTarget.go_1_18`)

https://nixos.org/manual/nixpkgs/stable/#ssec-cross-dependency-implementation
