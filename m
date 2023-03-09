From: "hx507" <hx507@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: 2.7 -> 3.1
Date: Thu, 09 Mar 2023 22:36:46 +0000
Message-ID: <216816.c1462922933@nixpkgs.nixlore.dev>
In-Reply-To: <216816@nixpkgs.nixlore.dev>
References: <216816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216816#issuecomment-1462922933
X-GitHub-Login: hx507
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manual patch disabling LTO is no longer necessary for p2pool v3.1 and onwards, as the original p2pool have disabled it in flake.nix:

https://github.com/SChernykh/p2pool/commit/14a1918fdadf1766cd1ab0c1301919494ac31734
