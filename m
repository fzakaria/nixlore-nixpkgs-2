From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Wed, 19 Jul 2023 04:51:20 +0000
Message-ID: <230596.r1536246189@nixpkgs.nixlore.dev>
In-Reply-To: <230596@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#pullrequestreview-1536246189
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR is open, `maturin` of nixpkgs is reached 1.0.0 in #230799.
This is why the build failed.
I can build it by applying these two patches.
https://github.com/sourmash-bio/sourmash/commit/9de27b6601af209ea69696c21586e755a5ca72c6
https://github.com/sourmash-bio/sourmash/commit/406b94598ec3660408e9d71610c7283e22f81ddf
