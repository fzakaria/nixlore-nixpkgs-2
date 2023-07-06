From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Thu, 06 Jul 2023 05:11:01 +0000
Message-ID: <233439.c1622998863@nixpkgs.nixlore.dev>
In-Reply-To: <233439@nixpkgs.nixlore.dev>
References: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439#issuecomment-1622998863
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix 2.15.1 has https://github.com/NixOS/nix/issues/8480 (which effectively breaks nix copy if ssh has controlmaster).
It seems that 2.17 is a week away so might not be worth doing the upgrade to 2.16 before then. But for future reference, I wonder if that problem would have warranted an early update of nix or if it would be in the category of "just don't use controlmaster" consideration.
