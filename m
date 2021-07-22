From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 0.9.0 -> 0.10.0
Date: Thu, 22 Jul 2021 05:23:22 +0000
Message-ID: <130631.c884663382@nixpkgs.nixlore.dev>
In-Reply-To: <130631@nixpkgs.nixlore.dev>
References: <130631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130631#issuecomment-884663382
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be backported to 21.05 given at least one critical bug (https://github.com/flameshot-org/flameshot/issues/1730) present in 0.9.0 (the current version in nixos-21.05) that is fixed in 0.10.0 (the current nixpkgs-unstable version)?

If yes, is it possible to use the "backport release-21.05" label or should I [manually file such a PR](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes)?
