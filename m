From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: switch to tmpDir during rebuilds
Date: Thu, 16 Dec 2021 15:07:40 +0000
Message-ID: <150065.c995903369@nixpkgs.nixlore.dev>
In-Reply-To: <150065@nixpkgs.nixlore.dev>
References: <150065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150065#issuecomment-995903369
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages` causing it to use `linuxPackages`.

Let's revert it them.
