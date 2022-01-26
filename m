From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erigon: 2021.09.04 -> 2022.01.02
Date: Wed, 26 Jan 2022 17:07:25 +0000
Message-ID: <156881.c1022405414@nixpkgs.nixlore.dev>
In-Reply-To: <156881@nixpkgs.nixlore.dev>
References: <156881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156881#issuecomment-1022405414
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-156881]$ ./results/erigon/bin/erigon 
INFO[01-26|17:04:55.059] Build info                               git_branch= git_tag= git_commit=
INFO[01-26|17:04:55.059] Starting Erigon on Ethereum mainnet... 
INFO[01-26|17:04:55.060] Maximum peer count                       ETH=100 total=100
INFO[01-26|17:04:55.060] Set global gas cap                       cap=50000000
INFO[01-26|17:04:55.097] Opening Database                         label=chaindata path=/home/alice/.local/share/erigon/chaindata
INFO[01-26|17:04:55.098] Initialised chain configuration          config="{ChainID: 1 Homestead: 1150000 DAO: 1920000 DAOSupport: true EIP150: 2463000 EIP155: 2675000 EIP158: 2675000 Byzantium: 4370000 Constantinople: 7280000 Petersburg: 7280000 Istanbul: 9069000, Muir Glacier: 9200000, Berlin: 12244000, London: 12965000, Arrow Glacier: 13773000, Engine: ethash}"
INFO[01-26|17:04:55.098] Disk storage enabled for ethash DAGs     dir=/home/alice/.local/share/erigon/ethash-dags count=2
INFO[01-26|17:04:55.098] Initialising Ethereum protocol           network=1
INFO[01-26|17:04:55.099] Effective                                prune="--prune="
INFO[01-26|17:04:55.645] Starting private RPC server              on=127.0.0.1:9090
INFO[01-26|17:04:55.646] [1/15 Headers] Waiting for headers...    from=0
INFO[01-26|17:04:55.941] Started P2P networking                   version=66 self=enode://dfdc6b01159e1308021052e1f9808a27d9194fd83a72258a5777565aec87e5ff4efd11988e1e6e0e1d82879c2d0a61f32de60b94ab4f1a1fef27f9f929ae9a6d@127.0.0.1:30303 name=erigon/v2022.01.2/linux-amd64/go1.16.13
^CINFO[01-26|17:04:59.577] Got interrupt, shutting down... 
^[[AINFO[01-26|17:05:01.729] Successfully update p2p node database    path=/home/alice/.local/share/erigon/nodes/eth66 updated=0 deleted=20
INFO[01-26|17:05:01.729] database closed                          label=sentry
INFO[01-26|17:05:01.752] database closed                          label=chaindata
INFO[01-26|17:05:01.752] database closed                          label=txpool
```
