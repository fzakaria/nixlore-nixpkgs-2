From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Sun, 04 Dec 2022 21:18:38 +0000
Message-ID: <199830.c1336519676@nixpkgs.nixlore.dev>
In-Reply-To: <199830@nixpkgs.nixlore.dev>
References: <199830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830#issuecomment-1336519676
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit: let's drop the systemd's override, too?

good catch!

For the rest:
 - suricatta 7.0 is still in beta state, but that's not a blocker as it can still use libbpf_0.
 - slurm (@jagajaga @markuskowa), dpdk (@magenbluten @orivej @Mic92 @zhaofengli), and p4c (@RaitoBezarius) have been upgraded to libbpf_1 implicitely with this: as said in the first message they all build and libbpf upgrade breakages all have been obvious so far (deprecations that'd make programs stop compiling) so I think it's safe to assume they work, but if you'd like to test that'd be appreciated.
