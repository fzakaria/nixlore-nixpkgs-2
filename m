From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: Move dune, ocaml and findlib to nativeBuildInputs
Date: Thu, 24 Feb 2022 14:49:44 +0000
Message-ID: <161111.c1049936174@nixpkgs.nixlore.dev>
In-Reply-To: <161111@nixpkgs.nixlore.dev>
References: <161111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161111#issuecomment-1049936174
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a new `extraNativeBuildInputs` optional argument is added to `mkDerivation`, then the documentation in `doc/languages-frameworks/coq.section.md` should be updated, and some guidance should be provided as to when use `extraNativeBuildInputs` vs `extraBuildInputs`.
