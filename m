From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sun, 01 May 2022 12:37:21 +0000
Message-ID: <168826.c1114225335@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1114225335
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm not mistaken, GRUB2 support for RISC-V should be in-place. Are we waiting for a GRUB2 release to allow for enabling GRUB for boards like this?

But we still have to chainload grub from u-boot, right? That makes little sense to me.
