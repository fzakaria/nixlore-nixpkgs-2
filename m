From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: 5.4.9 -> 5.4.10.1
Date: Mon, 18 Sep 2023 19:19:52 +0000
Message-ID: <255395.r1631810403@nixpkgs.nixlore.dev>
In-Reply-To: <255395@nixpkgs.nixlore.dev>
References: <255395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255395#pullrequestreview-1631810403
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changes: https://github.com/VectorCamp/vectorscan/compare/vectorscan/5.4.9...vectorscan/5.4.10.1

Release contains some bugfixes, hyperscan backports, and `FAT_RUNTIME` support for linux-aarch64.

Fat binary thing seems to work:
- The build log shows building objects for neon, sve, and sve2.
- The .so exports symbols with prefixes neon, sve, and sve2.

All pyperscan tests pass.

Result of `nixpkgs-review pr 255395` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- python310Packages.pyperscan
- python310Packages.pyperscan.dist
- python311Packages.pyperscan
- python311Packages.pyperscan.dist
- vectorscan

Reviewed-by: tnias <tnias@users.noreply.github.com>
