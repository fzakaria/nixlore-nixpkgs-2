From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix ledger devices support
Date: Mon, 24 Apr 2023 17:37:16 +0000
Message-ID: <227894.c1520572910@nixpkgs.nixlore.dev>
In-Reply-To: <227894@nixpkgs.nixlore.dev>
References: <227894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227894#issuecomment-1520572910
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build` doesn't fail if `license` is not set or if extra `icense` attribute is set, package could build with that typo just fine. And I did verify that it works. ofborg metadata check is nice but was taking too long time to notice it right away, now applied other suggestions as well.
