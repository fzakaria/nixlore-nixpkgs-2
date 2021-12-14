From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix bootstrap tools on aarch64 64k page size system
Date: Tue, 14 Dec 2021 13:09:52 +0000
Message-ID: <150659.c993523365@nixpkgs.nixlore.dev>
In-Reply-To: <150659@nixpkgs.nixlore.dev>
References: <150659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150659#issuecomment-993523365
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Getting the tarball.  We already have them, I think: https://hydra.nixos.org/job/nixpkgs/trunk/stdenvBootstrapTools.aarch64-linux.dist
2. Preparing a nixpkgs commit to use some particular version (relatively easy) + do some testing
3. Convincing someone with permissions to upload it (may be hard)

You can watch a similar case in real time 🍿  https://github.com/NixOS/nixpkgs/pull/147942
