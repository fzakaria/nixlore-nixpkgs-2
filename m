From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm11-ce: 21.3.0 -> 22.0.0.2
Date: Thu, 27 Jan 2022 02:33:54 +0000
Message-ID: <156918.c1022789114@nixpkgs.nixlore.dev>
In-Reply-To: <156918@nixpkgs.nixlore.dev>
References: <156918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156918#issuecomment-1022789114
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada no problem, I removed datalevin from clojure-lsp replaced by transit :) Next release will already avoid lots of graalvm issues, and I'll probably need to change the derivation so I'm ok with merging this

You may want to bump `clojure-lsp` first maybe them, since once datalevin is removed `clojure-lsp` should build with either version of GraalVM.

But your call. I am waiting just for the `x86_64-darwin` checks.
