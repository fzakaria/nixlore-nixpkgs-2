From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] separateDebugInfo: Use --strip-unneeded
Date: Wed, 23 Mar 2022 14:22:03 +0000
Message-ID: <160259.c1076434566@nixpkgs.nixlore.dev>
In-Reply-To: <160259@nixpkgs.nixlore.dev>
References: <160259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160259#issuecomment-1076434566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, this PR is most likely what broke elfutils test(s).  No idea why, but I can reproduce the issue :-/
https://hydra.nixos.org/log/31vfs30d52df2lkfjjd9b048b47f4m60-elfutils-0.186.drv
