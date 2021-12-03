From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Fri, 03 Dec 2021 20:01:54 +0000
Message-ID: <147596.c985792168@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-985792168
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's both, #145768 should reach nixos-unstable in several days. We can add `boot.kernelModules = [ "binder_linux" ]; boot.kernelPackages = pkgs.linxuPackages_xanmod;` for now. Some GPUs do not work, in that case software rendering can be enabled, see: https://wiki.archlinux.org/title/Waydroid#GPU_Requirements
