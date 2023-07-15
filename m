From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 15:46:52 +0000
Message-ID: <243673.c1636806097@nixpkgs.nixlore.dev>
In-Reply-To: <243673@nixpkgs.nixlore.dev>
References: <243673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243673#issuecomment-1636806097
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuation of #243569 

@SuperSandro2000 we are adding a own Makefile and not using the openwrt one, cause that assumes that we are building openwrt as a whole and not just the module, and it just does not work in our context. So I opted to instead use a simplistic Makefile, which works and produces a working kernel module. This MAY mean that we have Nix specific bugs (which are reproducible!), but I dont assume it will happen.
