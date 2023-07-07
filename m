From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] python3Packages.nix-prefetch-github: 6.0.1 -> 7.0.0
Date: Fri, 07 Jul 2023 16:58:00 +0000
Message-ID: <242092.c1625691043@nixpkgs.nixlore.dev>
In-Reply-To: <242092@nixpkgs.nixlore.dev>
References: <242092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242092#issuecomment-1625691043
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! There are a few dozen usages of `nix-prefetch-github` in update scripts -- could those be updated in this PR to use the new `hash` field?
