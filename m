From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: 1.34 -> 1.35
Date: Fri, 21 Jul 2023 09:01:11 +0000
Message-ID: <244293.c1645248633@nixpkgs.nixlore.dev>
In-Reply-To: <244293@nixpkgs.nixlore.dev>
References: <244293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244293#issuecomment-1645248633
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on aarch64-darwin is due to a timeout building LLVM:

> error: building of '/nix/store/f55z96yl2ki5j60q3jkfjqkfgvwqv4ld-llvm-11.1.0.drv!out' from .drv file timed out after 3600 seconds

Everything built fine for me.
