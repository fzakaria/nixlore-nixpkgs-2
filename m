From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: called with unexpected argument 'nftablesSupport'
Date: Wed, 03 Nov 2021 11:26:38 +0000
Message-ID: <144420.c958941773@nixpkgs.nixlore.dev>
In-Reply-To: <144420@nixpkgs.nixlore.dev>
References: <144420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144420#issuecomment-958941773
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced by this commit:
https://github.com/NixOS/nixpkgs/commit/b112f366fb6853ca8582cdef2def20acc4717af5

Apparently, nftables are the default now. You should be able to safely remove the `nftablesSupport = true` override.
