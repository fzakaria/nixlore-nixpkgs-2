From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: 2.2.3 -> 2.2.4
Date: Thu, 18 Feb 2021 19:07:38 +0000
Message-ID: <113619.c781570432@nixpkgs.nixlore.dev>
In-Reply-To: <113619@nixpkgs.nixlore.dev>
References: <113619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113619#issuecomment-781570432
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:. I was thinking this update may have fixed that error, but I just checked and it does not. (I ran `NIXPKGS_ALLOW_BROKEN=1 nix build -f . python3Packages.tiledb` after the merge of this PR. Same error as referenced in https://github.com/NixOS/nixpkgs/commit/a748566693c8166beabb39641bba7eca22ca2fc1)
