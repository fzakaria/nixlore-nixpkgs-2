From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sat, 05 Mar 2022 11:38:31 +0000
Message-ID: <147596.c1059747786@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-1059747786
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tgunnoe `binder_linux` and `ashmem` have made into nixos-unstable in mainline Linux as static modules. There should be no need to switch to xanmod or modify `boot.kernelModules`. I have managed to reproduce the issue, but only on sway, gnome and plasma work fine.
