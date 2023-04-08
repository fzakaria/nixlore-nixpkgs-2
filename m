From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Sat, 08 Apr 2023 23:58:05 +0000
Message-ID: <225274.c1501000484@nixpkgs.nixlore.dev>
In-Reply-To: <225274@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#issuecomment-1501000484
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckiee, hi! Since you are maintainer of the PufferPanel package, can you take a look at this?

This is based on [pufferpanel module](https://github.com/tie-infra/nix-config/blob/0ac9b235ed22ac92016d7bdf91866bc3c2b72343/modules/pufferpanel/default.nix) from my homelab infrastructure, but I haven’t deployed the version submitted in this PR yet, so it’s marked as a draft. Main differences are systemd service hardening and more options for running the service.
