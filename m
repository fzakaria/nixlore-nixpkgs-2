From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Mon, 12 Jun 2023 14:32:02 +0000
Message-ID: <149692.c1587470688@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1587470688
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, we could consider enabling this by default via `haskellPackages.mkDerivation` on `aarch64-darwin`.

Can you compare output size of built libraries with and without this flag? Stripping efficiency would be interesting to know for making this decision.
