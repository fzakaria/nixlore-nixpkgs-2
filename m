From: "aabccd021" <aabccd021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars-wasm: init at 0.20.8
Date: Fri, 07 Jul 2023 00:05:58 +0000
Message-ID: <241981.c1624455548@nixpkgs.nixlore.dev>
In-Reply-To: <241981@nixpkgs.nixlore.dev>
References: <241981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241981#issuecomment-1624455548
X-GitHub-Login: aabccd021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional notes:
- [Build instruction for tree-sitter grammar wasm](https://github.com/tree-sitter/tree-sitter/blob/master/lib/binding_web/README.md#generate-wasm-language-files)
- LLVM grammar failed to build on my machine, hence omitted
- Some grammar has irregular wasm output file name (e.g `tree-sitter-ql-dbscheme` on PR), so it needs to be overrided manually via `wasmName` variable
- The new file [grammar-wasm.nix](https://github.com/NixOS/nixpkgs/blob/746b9b094f724e1669a2f2121c80b6e2c1cd48c9/pkgs/development/tools/parsing/tree-sitter/grammar-wasm.nix) was made based on similarly behaving [grammar.nix](https://github.com/NixOS/nixpkgs/blob/746b9b094f724e1669a2f2121c80b6e2c1cd48c9/pkgs/development/tools/parsing/tree-sitter/grammar.nix) for easier review
