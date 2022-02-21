From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Mon, 21 Feb 2022 10:02:09 +0000
Message-ID: <161111.r888451576@nixpkgs.nixlore.dev>
In-Reply-To: <161111@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#pullrequestreview-888451576
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never really understood cross-compilation, so I cannot comment on the `nativeBuildInputs` / `buildInputs` difference (if it solves the issue, then good), but:

1. Shouldn't all the `ocamlBuildInputs` be included in `nativeBuildInputs` then (instead of some being duplicated)?
2. Why the menhir dependency? AFAICT, Coq does not depend on menhir and never has.
