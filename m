From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Sat, 18 Dec 2021 10:19:23 +0000
Message-ID: <150880.c997181369@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-997181369
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers I tried updating `darwin.network_cmds` to 606.140.1, because it seems like an important package on your platform, but it doesn't build, because it can't find `<net/net_api_stats.h>`. That's probably part of a more modern `xnu`, idk, idc. Is `network_cmds` really unimportant enough that it's fine for it to depend on an openssl release from 2019?
