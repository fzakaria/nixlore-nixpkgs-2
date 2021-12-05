From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigbee2mqtt: 1.16.2 -> 1.22.1
Date: Sun, 05 Dec 2021 12:39:26 +0000
Message-ID: <147985.c986223153@nixpkgs.nixlore.dev>
In-Reply-To: <147985@nixpkgs.nixlore.dev>
References: <147985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147985#issuecomment-986223153
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also do not like to have a different lock file than what the upstream package use. But packaging this package in Nix is not easy. We had no updates for more than year in nixpkgs, so I looked for a simpler approach which ended in this PR.
But I am happy if you or somebody else can maintain this package with node2nix.
