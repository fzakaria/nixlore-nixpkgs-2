From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Thu, 07 Jul 2022 14:15:13 +0000
Message-ID: <149692.c1177684790@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1177684790
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone on M1 experiencing this issue, overriding with the x86_64-darwin package works with Rosetta.
