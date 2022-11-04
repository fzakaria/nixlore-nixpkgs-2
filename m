From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: start new peers when they are added
Date: Fri, 04 Nov 2022 15:50:07 +0000
Message-ID: <199416.c1303791901@nixpkgs.nixlore.dev>
In-Reply-To: <199416@nixpkgs.nixlore.dev>
References: <199416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199416#issuecomment-1303791901
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it works, but not in the way I expected: nixos-rebuild says:
```
the following new units were started: wireguard-wg0-peer-RI3raw000B0z5mTYbusIz39LmInoAOpQVutTTbtYYHQ\x3d.service                                                                             
```
instead of something like `restarting wireguard-wg0.target`
