From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] haskellPackages.{github,nix-thunk}: Fix
Date: Thu, 16 Dec 2021 13:18:16 +0000
Message-ID: <150915.c995808520@nixpkgs.nixlore.dev>
In-Reply-To: <150915@nixpkgs.nixlore.dev>
References: <150915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150915#issuecomment-995808520
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, because <https://github.com/NixOS/nixpkgs/pull/146398> bypassed the `haskell-updates` cycle we now can't regenerate the set on stable.
