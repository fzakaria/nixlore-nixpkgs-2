From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: ensure we do not overwrite the partition table when EFI is in use
Date: Tue, 06 Sep 2022 00:23:54 +0000
Message-ID: <189935.c1237542960@nixpkgs.nixlore.dev>
In-Reply-To: <189935@nixpkgs.nixlore.dev>
References: <189935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189935#issuecomment-1237542960
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@T0astBread I believe this was a regression introduced in https://github.com/NixOS/nixpkgs/pull/178531 but I could be wrong. (in which case we might want to consider a backport to 22.05)
