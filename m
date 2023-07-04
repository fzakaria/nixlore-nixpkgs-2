From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Tue, 04 Jul 2023 10:05:24 +0000
Message-ID: <241373.r1512532988@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#pullrequestreview-1512532988
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the regex doesn't scale too well to large stores.
You could probably make it faster still by adding support for multiple paths in `mkfs.erofs`, but I guess this is already an improvement.
