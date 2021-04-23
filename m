From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: deduplicate by using haskellPackages
Date: Fri, 23 Apr 2021 09:19:28 +0000
Message-ID: <120237.c825524645@nixpkgs.nixlore.dev>
In-Reply-To: <120237@nixpkgs.nixlore.dev>
References: <120237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120237#issuecomment-825524645
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner I have also developed a [NixOS module to run wstunnel](https://github.com/hmenke/nixos-modules/blob/master/modules/wstunnel/module.nix) for myself to tunnel WireGuard over Websockets when I find myself in a network that blocks UDP :angry:.  If you find this useful, I'd write some docs and a NixOS test to upstream it.
