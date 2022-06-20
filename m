From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Mon, 20 Jun 2022 20:56:42 +0000
Message-ID: <110571.c1160840978@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-1160840978
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures extracted from this iteration:
- [x] gmtp: https://github.com/NixOS/nixpkgs/pull/178536
- [x] uim: https://github.com/NixOS/nixpkgs/pull/178538
- [x] vscode-extensions.ms-python.python (lttng-ust-2.10.5): https://github.com/NixOS/nixpkgs/pull/178370
- [x] ocaml-ng.ocamlPackages_4_05.lablgtk: https://github.com/NixOS/nixpkgs/pull/178373
- [x] a52dec (darwin): ended up being not -fcommon-specific
  - [x] a52dec aarch64-darwin fix: https://github.com/NixOS/nixpkgs/pull/180194
- [x] bs-platform: https://github.com/NixOS/nixpkgs/pull/179253
- [x] sbcl (darwin): https://github.com/NixOS/nixpkgs/pull/179934
- [x] texlive.bin.xdvi (darwin): https://github.com/NixOS/nixpkgs/pull/179943
