From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypaint: fetch patch to fix python 3.11 build
Date: Thu, 31 Aug 2023 01:42:35 +0000
Message-ID: <252305.r1603713690@nixpkgs.nixlore.dev>
In-Reply-To: <252305@nixpkgs.nixlore.dev>
References: <252305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252305#pullrequestreview-1603713690
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems to work fine with python311.
`nix-build -I nixpkgs=. -E 'with (import <nixpkgs>{}); mypaint.override { python3 = python311; }'`

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
