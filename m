From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Sun, 24 Sep 2023 07:58:18 +0000
Message-ID: <250792.r1641016236@nixpkgs.nixlore.dev>
In-Reply-To: <250792@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#pullrequestreview-1641016236
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An improvement is to harden the services, at least use `DynamicUser`.  This is doable.  Check [the kanata module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/kanata.nix) for an example.

This suggestion is not a blocker for this PR.
