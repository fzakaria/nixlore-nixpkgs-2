From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Tue, 04 Jul 2023 19:34:40 +0000
Message-ID: <241373.c1620650471@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#issuecomment-1620650471
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could probably make it faster still by adding support for multiple paths in `mkfs.erofs`

I thought about that but then I couldn't find the patience for the Kernel mailing list and C.

It would be a lovely feature of `mkfs.erofs` though and I if it is ever implemented, I'll glady switch to it.
