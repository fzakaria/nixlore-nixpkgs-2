From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Sat, 08 Jan 2022 20:02:13 +0000
Message-ID: <153770.c1008129221@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1008129221
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is clojure-lsp that is calling since the sample-test from integration-tests is a deps.edn project, [ref](https://github.com/clojure-lsp/clojure-lsp/blob/master/src/clojure_lsp/settings.clj#L22).
