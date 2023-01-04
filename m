From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov: init at 0.13.0
Date: Wed, 04 Jan 2023 18:44:56 +0000
Message-ID: <209034.c1371290997@nixpkgs.nixlore.dev>
In-Reply-To: <209034@nixpkgs.nixlore.dev>
References: <209034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209034#issuecomment-1371290997
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please consider installing README.md and less.yaml?

Done, thanks for the tip.

I'd love to add something akin to `ov-less` that'd be a thin `writeShellScript` wrapper around `ov --config ov-less.yaml`, but the magic of `symlinkJoin` escapes me for now.
