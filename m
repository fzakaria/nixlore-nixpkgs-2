From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Add initrd secrets support
Date: Mon, 25 Apr 2022 15:23:21 +0000
Message-ID: <170098.r952053956@nixpkgs.nixlore.dev>
In-Reply-To: <170098@nixpkgs.nixlore.dev>
References: <170098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170098#pullrequestreview-952053956
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reasonable, but see inline, and why are the secrets placed in `/.initrd-secrets` and not at the root of the initramfs? That seems like an unnecessary extra step, but maybe there's a good reason to do it for which an explanatory comment would be good :)
