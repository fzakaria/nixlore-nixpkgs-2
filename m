From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_jackline:_2020-04-24_=E2=86=92_2020-09-03?=
Date: Mon, 07 Sep 2020 04:44:07 +0000
Message-ID: <97122.c688030520@nixpkgs.nixlore.dev>
In-Reply-To: <97122@nixpkgs.nixlore.dev>
References: <97122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97122#issuecomment-688030520
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding camlp4, it might be more valuable to rewrite the parser for SASL without the stream-parser notation of camlp4…

Regarding jackline in nixpkgs, I prefer without the last change. Indeed, it would allow to write: `jackline.override { inherit (ocamlPackages) tls; }`. Such a nonsense is much harder to write when the package expects a single argument for a consistent set of OCaml libraries.

But you are the maintainer.
