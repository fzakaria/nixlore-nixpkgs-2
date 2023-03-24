From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: add darwin.Security build input
Date: Fri, 24 Mar 2023 15:22:59 +0000
Message-ID: <222243.c1482987649@nixpkgs.nixlore.dev>
In-Reply-To: <222243@nixpkgs.nixlore.dev>
References: <222243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222243#issuecomment-1482987649
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way to propagate the dependency would be with *makeWapper* and *LD_LIBRARY_PATH*, I think this is fine for Darwin.
https://github.com/NixOS/nixpkgs/blob/31254120db53fe07d9f1f05fa8ff41af8feaac03/pkgs/development/compilers/nim/default.nix#L271
