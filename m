From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Sat, 08 Jan 2022 20:03:57 +0000
Message-ID: <153770.c1008129624@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1008129624
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps I should try some variant of makeWrapper around a test version of the built lsp to see if that helps pass the check test?

@willcohen sounds like a good approach to me.
Also, [this stale PR](https://github.com/clojure-lsp/clojure-lsp/pull/604) may give some ideas, it was a try of making a flakes derivation on the clojure-lsp project
