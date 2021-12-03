From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Fri, 03 Dec 2021 00:03:24 +0000
Message-ID: <147658.c985099850@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-985099850
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is that for non-nixos environments ? haven't had this issue so far on nixos but then I dont use treesitter much

This is a massive problem on both nix and nixos systems as neovim cannot locate libstdc++ for tree-siiter. One problem with this pr is that it doesn't work for all parsers, but it works for most. a simple override of the gcc could make it support more parsers
