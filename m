From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Thu, 06 Jan 2022 22:33:45 +0000
Message-ID: <153770.c1006984520@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1006984520
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know what it is, with the latest clojjre-lsp version, we made it critical the classpath scan error that was already happening on nix, there is a flag to allow this error and proceed: `api exit-on-errors?`
https://clojure-lsp.io/settings/
We need to check the best way to set this, maybe just apply a patch adding this config to the integration sample test
