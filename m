From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia driver does not build on latest 22.05 channel release
Date: Tue, 28 Jun 2022 12:51:08 +0000
Message-ID: <178653.c1168681812@nixpkgs.nixlore.dev>
In-Reply-To: <178653@nixpkgs.nixlore.dev>
References: <178653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178653#issuecomment-1168681812
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does it work if you restart the build multiple times?

in my case that "fixes" this error

> error: derivation '/nix/store/b1flxw069gkn3anj3q6wday7ahn2bvnd-linux-5.15.47-modules.drv' requires non-existent output 'bin' from input derivation '/nix/store/avxbrgbyf28950zq5vx5q615fic7rrmw-nvidia-x11-515.48.07-5.15.47.drv'

nix bug &rarr; https://github.com/NixOS/nix/issues/6572
