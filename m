From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] ghc: add new version 8.8.4
Date: Sun, 26 Jul 2020 22:00:10 +0000
Message-ID: <93940.c664045834@nixpkgs.nixlore.dev>
In-Reply-To: <93940@nixpkgs.nixlore.dev>
References: <93940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93940#issuecomment-664045834
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti which one did you mean is needing a backport?
- 6d54b2f918c ghc 8.8.4, 8.10.1: disable profiled builds on aarch64 to avoid 2GB output limit (UPDATE: #94372 pointless)
- 8ffedd83693 haskellPackages: bump default compiler to ghc-8.8.4
