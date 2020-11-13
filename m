From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mirage: init at 3.9.0
Date: Fri, 13 Nov 2020 14:58:31 +0000
Message-ID: <103040.c726811310@nixpkgs.nixlore.dev>
In-Reply-To: <103040@nixpkgs.nixlore.dev>
References: <103040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103040#issuecomment-726811310
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might make sense for dune. But won’t you also need ocaml, ocamlfind, ocamlbuild, and a handful of OCaml libraries. It seems futile to try to have them all within the wrapped `mirage`: so, is it better to have some but not all rather than none?
