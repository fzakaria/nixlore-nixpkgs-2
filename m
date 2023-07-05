From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlformat: Move into 'ocamlPackages'
Date: Wed, 05 Jul 2023 22:20:17 +0000
Message-ID: <241708.c1622606493@nixpkgs.nixlore.dev>
In-Reply-To: <241708@nixpkgs.nixlore.dev>
References: <241708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241708#issuecomment-1622606493
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though many ocaml tools are still defined outside of `ocamlPackages` (29 in `pkgs/development/tools/ocaml/`).

Only 8 of these are not present in ocamlPackages:

```
obelisk
obuild
ocaml-top
ocsigen-i18n
omake
opaline
opam 
opam2json
```
