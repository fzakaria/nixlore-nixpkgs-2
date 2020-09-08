From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_jackline:_2020-04-24_=E2=86=92_2020-09-03?=
Date: Tue, 08 Sep 2020 16:50:04 +0000
Message-ID: <97122.c689006089@nixpkgs.nixlore.dev>
In-Reply-To: <97122@nixpkgs.nixlore.dev>
References: <97122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97122#issuecomment-689006089
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it is better not to package `camlp4` for recent versions of OCaml: legacy programs that depend on it can use legacy versions of OCaml (4.08 is not yet very old); maintained program should find a way out of camlp4…

In the particular case of `erm_xmpp`, it shouldn’t be a lot of work to rewrite the parser using menhir or some combinator library (e.g. `angstrom`).
