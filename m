From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: default memorySize 384 -> 1024
Date: Sat, 20 Nov 2021 23:10:23 +0000
Message-ID: <146804.c974724553@nixpkgs.nixlore.dev>
In-Reply-To: <146804@nixpkgs.nixlore.dev>
References: <146804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146804#issuecomment-974724553
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would update the default only, when all tests have to set higher memory sizes.
But if we really wan to update, then we should also remove all memory size configurations which are less than the new value.
