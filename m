From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: use system jemalloc
Date: Sat, 15 Jul 2023 06:29:51 +0000
Message-ID: <243398.r1531297481@nixpkgs.nixlore.dev>
In-Reply-To: <243398@nixpkgs.nixlore.dev>
References: <243398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243398#pullrequestreview-1531297481
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by launching both native `aarch64-linux` and cross-compiled `aarch64-linux` (using my trusty Raspberry Pi). While I don't think I have any ARM hardware with 16KB pages, I can at least verify it launches and doesn't immediately crash on...more standard and boring machines :sparkles:

Reviewed-by: vikanezrimaya <vikanezrimaya@users.noreply.github.com>
