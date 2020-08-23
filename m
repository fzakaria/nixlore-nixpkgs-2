From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: 2.03.09 -> 2.03.10
Date: Sun, 23 Aug 2020 14:00:42 +0000
Message-ID: <96013.c678778051@nixpkgs.nixlore.dev>
In-Reply-To: <96013@nixpkgs.nixlore.dev>
References: <96013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96013#issuecomment-678778051
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog](https://github.com/lvmteam/lvm2/blob/231cdd0efbe73c7a2a4c69969df7e0f5b63f7f2c/WHATS_NEW#L4) for reference.

Running `nixpkgs-review` on seems kind of… useless, because it tries to rebuild a bunch of big stuff, some of which is apparently broken, but probably was beforehand?

The `nixos/tests/installer.nix` test still passes though, so that's good.
