From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add `buildGrammar` to `passthru`
Date: Fri, 06 Jan 2023 12:01:17 +0000
Message-ID: <209198.c1373542767@nixpkgs.nixlore.dev>
In-Reply-To: <209198@nixpkgs.nixlore.dev>
References: <209198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209198#issuecomment-1373542767
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica: I think exposing the parsers is generally useful:
To access a parser, you can grab any `tree-sitter` binding, load a parser from `builtGrammars` (or use `buildGrammar`), done.

Or do you want to change the format of the parser derivation output?
