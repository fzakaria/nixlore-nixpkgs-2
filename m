From: "aabccd021" <aabccd021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars-wasm: init at 0.20.8
Date: Thu, 06 Jul 2023 23:37:17 +0000
Message-ID: <241981.c1624435132@nixpkgs.nixlore.dev>
In-Reply-To: <241981@nixpkgs.nixlore.dev>
References: <241981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241981#issuecomment-1624435132
X-GitHub-Login: aabccd021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[tree-sitter](https://github.com/tree-sitter/tree-sitter) is a code parsing tool and tree-sitter grammars (e.g. ) are the parser grammar for each language.

The tree-sitter grammars can be built into native build (used in native platform such as neovim) or wasm build (mainly used in browser / server-side javascript).
Nix packages for native build is already available on `tree-sitter-grammars.tree-sitter-*`.

This PR adds ones for wasm build on `tree-sitter-grammars-wasm.tree-sitter-*`.
