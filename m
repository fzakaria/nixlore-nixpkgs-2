From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.influxdb: fix after Pandas bump
Date: Sun, 13 Aug 2023 23:39:22 +0000
Message-ID: <248967.c1676496562@nixpkgs.nixlore.dev>
In-Reply-To: <248967@nixpkgs.nixlore.dev>
References: <248967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248967#issuecomment-1676496562
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this patch is required in order to make `ceph` actually build, until upstream changes to using a newer `influxdb` python library.
