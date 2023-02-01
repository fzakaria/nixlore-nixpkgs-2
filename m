From: "karmanyaahm" <karmanyaahm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: CAP_NET_BIND_SERVICE for privileged ports
Date: Wed, 01 Feb 2023 17:13:03 +0000
Message-ID: <195524.c1412419040@nixpkgs.nixlore.dev>
In-Reply-To: <195524@nixpkgs.nixlore.dev>
References: <195524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195524#issuecomment-1412419040
X-GitHub-Login: karmanyaahm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue and then realized that I was overriding the caddy package [with a custom one](https://github.com/karmanyaahm/nixos-ipfs-caddy-web-server/blob/ec4d0994a06524179b09ec116ce5681e2a0afac9/customcaddy.nix) which did not include the upstream service. Maybe it was the same for OP.
