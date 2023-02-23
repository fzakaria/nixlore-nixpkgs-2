From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak snappy and tensorflow Haskell packages
Date: Thu, 23 Feb 2023 22:05:35 +0000
Message-ID: <217812.c1442491205@nixpkgs.nixlore.dev>
In-Reply-To: <217812@nixpkgs.nixlore.dev>
References: <217812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217812#issuecomment-1442491205
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx, for fixing this outdated package!

PR looks good and compiles.

For future reference: Feel free to run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` as part of your PR. That makes it easier to test. I have done it for you this time and pushed that to the haskell-updates branch.
