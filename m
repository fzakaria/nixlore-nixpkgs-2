From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdb: 11.2 -> 12.1
Date: Sat, 21 May 2022 05:58:02 +0000
Message-ID: <171216.c1133541978@nixpkgs.nixlore.dev>
In-Reply-To: <171216@nixpkgs.nixlore.dev>
References: <171216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171216#issuecomment-1133541978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke on i686-linux due to `-Wformat` issues (likely also on other 32-bit platforms).  Log: https://hydra.nixos.org/log/pwc8dmrff3x261s9vdrgblg81rfdgdmg-gdb-12.1.drv

EDIT: I can't see any patch on their ML or git.
