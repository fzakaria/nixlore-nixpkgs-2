From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.12.0 -> 0.12.1
Date: Fri, 01 Apr 2022 00:25:42 +0000
Message-ID: <164980.c1085263220@nixpkgs.nixlore.dev>
In-Reply-To: <164980@nixpkgs.nixlore.dev>
References: <164980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164980#issuecomment-1085263220
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch release [fixes](https://github.com/ipfs/go-ipfs/commit/816a128aaf963d72c4930852ce32b9a4e31924a1) a security issue with the docker-compose.yaml file in which the IPFS daemon API listens on all interfaces instead of only the loopback interface, which could allow remote callers to control your IPFS daemon. If you use the included docker-compose.yaml file, it is recommended to upgrade.

> See also the security advisory: [GHSA-fx5p-f64h-93xc](https://github.com/ipfs/go-ipfs/security/advisories/GHSA-fx5p-f64h-93xc)

From: https://github.com/ipfs/go-ipfs/releases/tag/v0.12.1
