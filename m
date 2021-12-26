From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-25
Date: Sun, 26 Dec 2021 09:05:38 +0000
Message-ID: <152145.c1001133645@nixpkgs.nixlore.dev>
In-Reply-To: <152145@nixpkgs.nixlore.dev>
References: <152145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152145#issuecomment-1001133645
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/150236 should be reverted, it breaks e.g. the guile build (on my end, for cross-compilation at least -> also for native compilation). See also discussion in that PR.

Edit: see https://github.com/NixOS/nixpkgs/pull/152205
