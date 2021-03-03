From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.2 -> 1.18.1
Date: Wed, 03 Mar 2021 01:00:51 +0000
Message-ID: <114896.c789342723@nixpkgs.nixlore.dev>
In-Reply-To: <114896@nixpkgs.nixlore.dev>
References: <114896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114896#issuecomment-789342723
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I missed this the last time.

https://github.com/NixOS/nixpkgs/pull/108130#issuecomment-753606579
https://github.com/svanderburg/node2nix/issues/46

```
$ nix-instantiate -A zigbee2mqtt
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/rr6c196xmlhcd49q6i8dm0746fw4vmrz-node_zigbee2mqtt-1.18.1.drv
$ du -h /nix/store/rr6c196xmlhcd49q6i8dm0746fw4vmrz-node_zigbee2mqtt-1.18.1.drv
5.0M	/nix/store/rr6c196xmlhcd49q6i8dm0746fw4vmrz-node_zigbee2mqtt-1.18.1.drv
```
