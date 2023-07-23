From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iproute2: Remove import from derivation
Date: Sun, 23 Jul 2023 03:28:45 +0000
Message-ID: <242453.r1542179461@nixpkgs.nixlore.dev>
In-Reply-To: <242453@nixpkgs.nixlore.dev>
References: <242453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242453#pullrequestreview-1542179461
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with my configuration. My configuration has some entries in `systemd.network.config.routeTables`. The option generates contents to `networking.iproute2.rttablesExtraConfig`. The content of the generated `/etc/iproute2/rt_tables` looks ok and the route table aliases work well.

Reviewed-by: linyinfeng <linyinfeng@users.noreply.github.com>
