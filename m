From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: default memorySize 384 -> 1024
Date: Sun, 21 Nov 2021 01:24:24 +0000
Message-ID: <146804.c974737130@nixpkgs.nixlore.dev>
In-Reply-To: <146804@nixpkgs.nixlore.dev>
References: <146804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146804#issuecomment-974737130
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would think that this should not increase physical memory usage if the VM is not using it. Because then I think it's fine and could lead to a speedup

yeah it only increases the max amount the vm can use but doesn't reserve it all
