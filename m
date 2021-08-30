From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: *attrByPath functions optimizations.
Date: Mon, 30 Aug 2021 15:07:24 +0000
Message-ID: <135494.c908421823@nixpkgs.nixlore.dev>
In-Reply-To: <135494@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494#issuecomment-908421823
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closing as this offers little to no benefit, further optimizations should be done at the evaluation/interpreter level. Micro-optimization at the nix level hinders readability, see https://github.com/NixOS/nixpkgs/pull/135840 for a discussion.
