From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeWrapper: Don't duplicate values when prefixing/suffixing, add tests
Date: Mon, 28 Jun 2021 18:31:18 +0000
Message-ID: <128503.r694247844@nixpkgs.nixlore.dev>
In-Reply-To: <128503@nixpkgs.nixlore.dev>
References: <128503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128503#pullrequestreview-694247844
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think there should be some reasoning behind the exact semantics of `--{prefix,suffix}-dedup`. Once it's there, it can't be changed easily.
