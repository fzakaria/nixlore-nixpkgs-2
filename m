From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rls: fix build
Date: Sat, 25 Jul 2020 20:53:36 +0000
Message-ID: <93849.r455315376@nixpkgs.nixlore.dev>
In-Reply-To: <93849@nixpkgs.nixlore.dev>
References: <93849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93849#pullrequestreview-455315376
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nit: `As of rustc 1.45.0, these env vars are required to build rustfmt and rls` -> `As of rustc 1.45.0, these env vars are required to build rls`

`rls` isn't directly related to `rustfmt`, so why care if this is necessary to build `rustfmt`, when a similar line is already present in its derivation? ;)

(I'd make this a code suggestion, but GitHub is broken in my Firefox for whatever reason, and I haven't gotten around to debugging it)
