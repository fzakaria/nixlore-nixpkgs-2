From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05]Build failure: uboot for riscv
Date: Thu, 01 Jun 2023 11:45:29 +0000
Message-ID: <235179.c1571898469@nixpkgs.nixlore.dev>
In-Reply-To: <235179@nixpkgs.nixlore.dev>
References: <235179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235179#issuecomment-1571898469
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breaking change was https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=aed44286efa8ae8717a77d94b51ac3614e2ca6dc which disables zifencei and zicsr by default as part of the update from 2.2 to 20191213, The patch for u-boot re enables the instructions required.
