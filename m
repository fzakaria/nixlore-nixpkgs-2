From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: remove error for invalid node names
Date: Wed, 28 Sep 2022 10:34:57 +0000
Message-ID: <151470.c1260713562@nixpkgs.nixlore.dev>
In-Reply-To: <151470@nixpkgs.nixlore.dev>
References: <151470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151470#issuecomment-1260713562
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix code has moved to `nixos/lib/testing/driver.nix`, but I lean more towards the solution in #181482, requiring attr names to be sensible, while allowing hostnames to be set independently of the attribute name.
