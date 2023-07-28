From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraUpFlags option
Date: Fri, 28 Jul 2023 18:35:18 +0000
Message-ID: <245570.c1656161238@nixpkgs.nixlore.dev>
In-Reply-To: <245570@nixpkgs.nixlore.dev>
References: <245570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245570#issuecomment-1656161238
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews.
@drupol There are over [20 flags](https://tailscale.com/kb/1241/tailscale-up/) we can pass to `tailscale up` so I'm going to go with `extraUpFlags`.
@Kranzes Done, also changed `pkgs.tailscale` to `cfg.package`.
