From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Create make-btrfs-fs library to match make-ext4-fs.
Date: Fri, 15 Sep 2023 04:36:27 +0000
Message-ID: <91956.c1720610745@nixpkgs.nixlore.dev>
In-Reply-To: <91956@nixpkgs.nixlore.dev>
References: <91956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91956#issuecomment-1720610745
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should there be a compressImage option?
> > https://github.com/NixOS/nixpkgs/blob/cd39cf1dbf3ead1df5f719146806fd98779529c1/nixos/lib/make-ext4-fs.nix#L90-L93
> > 
> > perhaps btrfs builtin compression?
> 
> I also think this would be beneficial but then you need root as you need to mount the filesystem for that. Or we would need to ask upstream if they could implement that without needing to mount.

btrfs builtin compression would be good but the resulting image could also be compressed like in make-ext4
