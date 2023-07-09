From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-06
Date: Sun, 09 Jul 2023 04:51:37 +0000
Message-ID: <241951.c1627604354@nixpkgs.nixlore.dev>
In-Reply-To: <241951@nixpkgs.nixlore.dev>
References: <241951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241951#issuecomment-1627604354
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also sounds related to those darwin changes:
- [x] `python310Packages.pyicu` + `texlive.bin.core` on `*-darwin`
  ```
  clang-11: error: unknown argument: '-n'
  ```
  https://hydra.nixos.org/build/226757640
  https://github.com/NixOS/nixpkgs/pull/242519
