From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt5: fix build for aarch64-darwin
Date: Sat, 20 Aug 2022 16:29:06 +0000
Message-ID: <186612.c1221361640@nixpkgs.nixlore.dev>
In-Reply-To: <186612@nixpkgs.nixlore.dev>
References: <186612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186612#issuecomment-1221361640
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed way to apply `minimum-macos-version = "11.0"` from patches to `postPatch` hooks. Also I've rebased PR to latest master there is no need to apply https://github.com/NixOS/nixpkgs/commit/10f06f9ae7a1da748f9a5a72be4d3605511e1f48 and https://github.com/NixOS/nixpkgs/commit/cf8d724787c0f87c2dae8bdc5cebc86d70111574. Both this commits are in master now.
