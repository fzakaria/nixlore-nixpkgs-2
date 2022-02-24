From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modprobe: install systemd's modprobe options
Date: Thu, 24 Feb 2022 21:07:52 +0000
Message-ID: <161391.c1050265575@nixpkgs.nixlore.dev>
In-Reply-To: <161391@nixpkgs.nixlore.dev>
References: <161391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161391#issuecomment-1050265575
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected `nixosTests.networking.scripted.link` [failure](https://hydra.nixos.org/build/168080969) to commit `c2147ab6` (from this PR).  EDIT: this is blocking the `nixos-unstable` channel now.
