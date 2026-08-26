From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.pygmentex: use new bin container instead of buildPythonApplication
Date: Wed, 26 Aug 2026 22:44:38 +0000
Message-ID: <248745.rc3867294057@nixpkgs.nixlore.dev>
In-Reply-To: <248745.patch.6f91d580306b@nixpkgs.nixlore.dev>
References: <248745@nixpkgs.nixlore.dev> <248745.patch.6f91d580306b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248745#discussion_r3867294057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -671,6 +671,7 @@ allPkgLists
>      // {
>        # for backward compatibility
>        latexindent = texlive.pkgs.latexindent;
> +      pygmentex = texlive.pkgs.pigmentex;

Where is pigmentex coming from? I find no mention of it inside nixpkgs.

```
       … while evaluating the attribute 'pygmentex'
         at «github:nuschtos/nuschtpkgs/e2ad8484344c6fc9212481564093e022b4d3ac99?narHash=sha256-9N%2BVdGs/8EEp4jmopPrA4nBrSfDLFEdNbu94Jswkvr0%3D»/pkgs/tools/typesetting/tex/texlive/default.nix:677:7:
          676|       latexindent = texlive.pkgs.latexindent;
          677|       pygmentex = texlive.pkgs.pigmentex;
             |       ^
          678|     };

       … while evaluating the attribute 'pkgs.pigmentex'
         at «github:nuschtos/nuschtpkgs/e2ad8484344c6fc9212481564093e022b4d3ac99?narHash=sha256-9N%2BVdGs/8EEp4jmopPrA4nBrSfDLFEdNbu94Jswkvr0%3D»/pkgs/tools/typesetting/tex/texlive/default.nix:663:3:
          662| // {
          663|   pkgs = tl;
             |   ^
          664|

       error: attribute 'pigmentex' missing
       at «github:nuschtos/nuschtpkgs/e2ad8484344c6fc9212481564093e022b4d3ac99?narHash=sha256-9N%2BVdGs/8EEp4jmopPrA4nBrSfDLFEdNbu94Jswkvr0%3D»/pkgs/tools/typesetting/tex/texlive/default.nix:677:19:
          676|       latexindent = texlive.pkgs.latexindent;
          677|       pygmentex = texlive.pkgs.pigmentex;
             |                   ^
          678|     };
       Did you mean pygmentex?
```
