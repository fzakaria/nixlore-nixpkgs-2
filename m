From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: start new peers when they are added
Date: Fri, 04 Nov 2022 11:36:46 +0000
Message-ID: <199416.c1303300845@nixpkgs.nixlore.dev>
In-Reply-To: <199416@nixpkgs.nixlore.dev>
References: <199416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199416#issuecomment-1303300845
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't that mean that the VPN is down for a very short period of time when adding new peers? Shouldn't we make sure that the unit adding a new peer to a VPN is actually started after being added (i.e. deployed)?

AFAIK, this is the ideal solution, yes.
