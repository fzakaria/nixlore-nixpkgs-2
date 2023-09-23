From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Sat, 23 Sep 2023 05:40:17 +0000
Message-ID: <254801.c1732221639@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1732221639
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin I suppose is more positive, but just to be clear I am still quite against this.

I agree too that impure bootstraps should not be used, instead cross-compiled bootstrap tools should be used if they're available. Some changes here could apply to cross-compilation too.

I think there's no need to wait for minimal-bootstrap to be ready because the programs needed are likely not going to support *BSD anytime soon
