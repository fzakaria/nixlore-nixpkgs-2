From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add wireguard to boot kernel modules
Date: Mon, 06 Nov 2023 22:43:11 +0000
Message-ID: <254259.c1796973019@nixpkgs.nixlore.dev>
In-Reply-To: <254259@nixpkgs.nixlore.dev>
References: <254259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254259#issuecomment-1796973019
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm no authority on wireguard or boot.kernelModules, but based on the commit message, why not make the forced loading of wireguard conditional on security.lockKernelModules?

Is there a downside to always loading the kernel module? As I understand it, it will be loaded as the service starts anyways. The only conflicting usecase I can imagine would be putting wireguard in `boot.initrd.kernelModules`, since I'm not sure how that interacts with `boot.kernelModules`.
