From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: start new peers when they are added
Date: Fri, 04 Nov 2022 13:26:28 +0000
Message-ID: <199416.c1303538579@nixpkgs.nixlore.dev>
In-Reply-To: <199416@nixpkgs.nixlore.dev>
References: <199416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199416#issuecomment-1303538579
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't that mean that the VPN is down for a very short period of time when adding new peers? Shouldn't we make sure that the unit adding a new peer to a VPN is actually started after being added (i.e. deployed)?

yes but I don't know how to do differently. I tried reloadTriggers instead of restartTriggers but systemd refuses to reload this type of units. If you have better suggestions I'm all ears :)
