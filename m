From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] glibc: 2.31 -> 2.32
Date: Sat, 15 Aug 2020 13:27:00 +0000
Message-ID: <95089.c674396308@nixpkgs.nixlore.dev>
In-Reply-To: <95089@nixpkgs.nixlore.dev>
References: <95089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95089#issuecomment-674396308
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you thought about which NixOS release this would be in? (I haven't looked into how "risky" this PR is.)

Probably 21.03: there are actually quite many packages using this `rpc`-stuff from `glibc` and right now we don't provide a replacement since we don't ship another `rpcgen` (fixed it on this branch in https://github.com/NixOS/nixpkgs/pull/95089/commits/2085f655990d1011bac1a8a95df8cf3be70ecec1), so downstream pkgs relying on this can't really migrate atm.
