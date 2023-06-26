From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: virt-v2v: init at 2.3.4
Date: Mon, 26 Jun 2023 14:55:28 +0000
Message-ID: <235432.c1607659314@nixpkgs.nixlore.dev>
In-Reply-To: <235432@nixpkgs.nixlore.dev>
References: <235432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235432#issuecomment-1607659314
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started picking this up, got to the point of
```
  OCAMLCMI utils.cmi
ocamlfind: [WARNING] Package `threads': Linking problems may arise because of the missing -thread or -vmthread switch
File "utils.mli", line 86, characters 29-34:
86 |                             (NBD.t -> 'a) ->
                                  ^^^^^
Error: Unbound module NBD
make[2]: *** [Makefile:925: utils.cmi] Error 2
make[2]: Leaving directory '/build/virt-v2v/lib'
make[1]: *** [Makefile:851: all-recursive] Error 1
make[1]: Leaving directory '/build/virt-v2v'
make: *** [Makefile:769: all] Error 2
error: builder for '/nix/store/q3zjhr9q1rb8bi9h9wzyxrmhjx8wrqpc-virt-v2v-2.3.4.drv' failed with exit code 2;
```
My progress so far is on https://github.com/NixOS/nixpkgs/compare/master...lheckemann:nixpkgs:v2v
