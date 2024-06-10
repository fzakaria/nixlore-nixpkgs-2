From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Mon, 10 Jun 2024 19:41:03 +0000
Message-ID: <252310.c2159153689@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2159153689
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would have expected this to have been solved by #253760 (and the follow up updates of the bootstrap files).

Looks like latest aarch64 bootstrap tools update was in https://github.com/NixOS/nixpkgs/commit/f05b5d40549a27ad71c82aebe49639d353d33c10 (February 2023) whereas #253760 was merged in September 2023.

Bumping them should fix this (at least I hope so).
