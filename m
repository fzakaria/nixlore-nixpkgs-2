From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.semantics: init
Date: Tue, 22 Jun 2021 02:55:48 +0000
Message-ID: <127537.c865488392@nixpkgs.nixlore.dev>
In-Reply-To: <127537@nixpkgs.nixlore.dev>
References: <127537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127537#issuecomment-865488392
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl @CohenCyril I run into this error which I'm not sure how to resolve, it seems that I can't use an older version of OCaml in the line

```nix
extraBuildInputs = (with coq.ocamlPackages; [ ocaml bignum findlib ocamlbuild ]);
```
