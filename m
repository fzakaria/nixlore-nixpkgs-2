From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.httpcore: 0.16.3 -> 0.17.0, add passthru.tests
Date: Wed, 22 Mar 2023 21:03:30 +0000
Message-ID: <222088.c1480256479@nixpkgs.nixlore.dev>
In-Reply-To: <222088@nixpkgs.nixlore.dev>
References: <222088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222088#issuecomment-1480256479
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks httpx-socks, because it expects httpcore<0.17.0.
