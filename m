From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: unbreak on aarch64-darwin
Date: Sun, 27 Nov 2022 02:32:50 +0000
Message-ID: <203170.c1328156837@nixpkgs.nixlore.dev>
In-Reply-To: <203170@nixpkgs.nixlore.dev>
References: <203170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203170#issuecomment-1328156837
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 203170` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- giac
- python310Packages.fpylll
- python310Packages.paranoid-crypto
- python39Packages.fpylll
- python39Packages.paranoid-crypto

  15 packages built:

- eclib
- gap
- gap-full
- gap-minimal
- gp2c
- lcalc
- pari
- python310Packages.cypari2
- python310Packages.cysignals
- python310Packages.pplpy
- python310Packages.primecountpy
- python39Packages.cypari2
- python39Packages.cysignals
- python39Packages.pplpy
- python39Packages.primecountpy
