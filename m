From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Wed, 16 Dec 2020 09:55:08 +0000
Message-ID: <105777.c746010648@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-746010648
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worry that zstd will be a bottleneck on fast drives.
https://facebook.github.io/zstd/:
|               | Ratio | Decompress |
|---------------|-------|------------|
| zstd 1.4.5 -1 | 2.884 | 1660 MB/s  |
| lz4 1.9.2     | 2.101 | 4530 MB/s  |
