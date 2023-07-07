From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars-wasm: init at 0.20.8
Date: Fri, 07 Jul 2023 02:08:15 +0000
Message-ID: <241981.rc1255133938@nixpkgs.nixlore.dev>
In-Reply-To: <241981.r1517632505@nixpkgs.nixlore.dev>
References: <241981@nixpkgs.nixlore.dev> <241981.r1517632505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241981#discussion_r1255133938
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -47,6 +47,17 @@ let
>  
>    buildGrammar = callPackage ./grammar.nix { };
>  
> +  grammarsSrc' = import ./grammars { inherit lib; } // extraGrammars;

Why these lines were introduced?
They look like adding a functionality not directly related to the title of this pull request. If this is the case, split them into a separate commit, and succinctly explain why they are needed.
