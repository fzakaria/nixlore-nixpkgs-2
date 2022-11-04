From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: module: rmem_max default
Date: Fri, 04 Nov 2022 07:48:56 +0000
Message-ID: <196311.c1303082235@nixpkgs.nixlore.dev>
In-Reply-To: <196311@nixpkgs.nixlore.dev>
References: <196311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196311#issuecomment-1303082235
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the conflict with transmission:

```console
error: The option `boot.kernel.sysctl."net.core.rmem_max"' is defined multiple times.

       Definition values:
       - In `/nix/store/xpqh7cjhrb479xlngki7pkg4msrg6w66-source/nixos/modules/services/web-servers/caddy/default.nix': 2500000
       - In `/nix/store/xpqh7cjhrb479xlngki7pkg4msrg6w66-source/nixos/modules/services/torrent/transmission.nix': "4194304"
(use '--show-trace' to show detailed location information)
```
