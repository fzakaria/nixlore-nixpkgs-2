From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: Speed up tests with squashfs instead of stored ext4 image
Date: Sat, 16 Jul 2022 08:18:34 +0000
Message-ID: <181537.c1186117162@nixpkgs.nixlore.dev>
In-Reply-To: <181537@nixpkgs.nixlore.dev>
References: <181537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181537#issuecomment-1186117162
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at EROFS, and it's just like squashfs but [faster](https://www.usenix.org/system/files/atc19-gao.pdf), it seems like a good option for this PR.
