From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dicts: add Dutch dictionary
Date: Wed, 09 Jun 2021 16:27:27 +0000
Message-ID: <125729.c857849364@nixpkgs.nixlore.dev>
In-Reply-To: <125729@nixpkgs.nixlore.dev>
References: <125729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125729#issuecomment-857849364
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/841c900baabc93b5dac79b8aed80560cc663156f/pkgs/development/libraries/hunspell/dictionaries.nix#L10
```
error: 'mkDict' at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/pkgs/development/libraries/hunspell/dictionaries.nix:8:3 called without required argument 'name'

       at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/pkgs/development/libraries/hunspell/dictionaries.nix:792:11:

          791|   nl_NL = nl_nl;
          792|   nl_nl = mkDict rec {
             |           ^
          793|     pname = "hunspell-dict-nl-nl";

       … while evaluating the attribute 'nl_NL'

       at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/pkgs/development/libraries/hunspell/dictionaries.nix:791:3:

          790|
          791|   nl_NL = nl_nl;
             |   ^
          792|   nl_nl = mkDict rec {

       … while evaluating anonymous lambda

       at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/lib/customisation.nix:133:53:

          132|       pkgs = f origArgs;
          133|       mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
             |                                                     ^
          134|     in

       … from call site

       at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/lib/customisation.nix:133:36:

          132|       pkgs = f origArgs;
          133|       mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
             |                                    ^
          134|     in

       … while evaluating 'mkAttrOverridable'

       at /home/USER/.cache/nixpkgs-review/pr-125729-1/nixpkgs/lib/customisation.nix:133:33:

          132|       pkgs = f origArgs;
          133|       mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
             |                                 ^
          134|     in

       … from call site

```
