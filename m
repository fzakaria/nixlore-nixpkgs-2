From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 10:55:56 +0000
Message-ID: <122806.c840481411@nixpkgs.nixlore.dev>
In-Reply-To: <122806@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#issuecomment-840481411
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These settings belong into configuration-hackage2nix.yaml.

I disagree. The `unsupported-platforms` mechanism is too cumbersome for these kinds of changes: It doesn't allow us to reuse `lib.platforms` and it requires us to expand the list of unsupported platforms as new platforms are added to haskell packages or even nixpkgs itself.
