From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 09:40:53 +0000
Message-ID: <147658.c985999653@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-985999653
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mind providing an example use case where the failure occurs?

Use neovim-master, and setup a parser like c or nix, and then try and use it. it fails hard on not being able to find libstdc++.so.6 on linux when it downloads the parsers and compiles them with cc
