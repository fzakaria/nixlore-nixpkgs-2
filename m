From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: switch to tmpDir during rebuilds
Date: Thu, 16 Dec 2021 14:57:06 +0000
Message-ID: <150065.c995894022@nixpkgs.nixlore.dev>
In-Reply-To: <150065@nixpkgs.nixlore.dev>
References: <150065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150065#issuecomment-995894022
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages` causing it to use `linuxPackages`.
