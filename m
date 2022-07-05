From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: 1.3.0 -> 1.4.0
Date: Tue, 05 Jul 2022 13:25:02 +0000
Message-ID: <180150.c1175057907@nixpkgs.nixlore.dev>
In-Reply-To: <180150@nixpkgs.nixlore.dev>
References: <180150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180150#issuecomment-1175057907
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to require OCaml ≥ 4.03. Please set `minimalOCamlVersion` accordingly.

I have set to `4.05` to comply with: https://github.com/ocaml/opam-repository/blob/master/packages/xmlm/xmlm.1.4.0/opam#L20
Also removed old way of checking version.
