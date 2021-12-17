From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Fri, 17 Dec 2021 22:58:13 +0000
Message-ID: <150880.c997078560@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-997078560
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One to go: `pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix`. No idea what that does tho and I don't do darwin so I guess we need a darwin maintainer to step up and help.

Besides those, some maintainers should probably be pinged, because some of these packages appear maintained. My personal stance is that not everything needs to be in nixpkgs and if software depends on an openssl release that hasn't been maintained for years, it shouldn't be. For some packages, the dependency could probably be removed though, e.g. because it's only needed in the checkPhase.
