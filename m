From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swapDevices: faster allocation
Date: Fri, 24 Jun 2022 07:52:25 +0000
Message-ID: <178839.c1165305166@nixpkgs.nixlore.dev>
In-Reply-To: <178839@nixpkgs.nixlore.dev>
References: <178839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178839#issuecomment-1165305166
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://man.archlinux.org/man/swapon.8#Files_with_holes
"Preallocated files created by [fallocate(1)](https://man.archlinux.org/man/fallocate.1.en) may be interpreted as files with holes too depending of the filesystem."
