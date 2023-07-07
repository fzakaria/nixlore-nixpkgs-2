From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars-wasm: init at 0.20.8
Date: Fri, 07 Jul 2023 02:08:34 +0000
Message-ID: <241981.rc1255134101@nixpkgs.nixlore.dev>
In-Reply-To: <241981.r1517632505@nixpkgs.nixlore.dev>
References: <241981@nixpkgs.nixlore.dev> <241981.r1517632505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241981#discussion_r1255134101
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -57,18 +68,29 @@ let
>            location = grammar.location or null;
>            generate = grammar.generate or false;
>          };
> -      grammars' = import ./grammars { inherit lib; } // extraGrammars;

Why this was removed?
