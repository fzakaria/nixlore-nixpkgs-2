From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Sun, 16 Jan 2022 08:40:37 +0000
Message-ID: <152626.c1013833925@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1013833925
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, `-j1` is a great idea to find the error deterministically! It seems that the line that blows it is around here: ~https://github.com/cockroachdb/cockroach/blob/9e1e2235a05ab0b2a77f917ba7bce303f6b8fe4a/Makefile#L1315~ https://github.com/cockroachdb/cockroach/blob/0c8df44947208da2f6234d2736e8ab6d3b0937c0/Makefile#L1269

~But these lines haven't been changed since 3-4 years.~ They've changed in the last 7 months. Let's have a look.

EDIT: Wrong version
