From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages_4_12.dune is broken
Date: Fri, 26 Feb 2021 06:05:20 +0000
Message-ID: <114421.c786434056@nixpkgs.nixlore.dev>
In-Reply-To: <114421@nixpkgs.nixlore.dev>
References: <114421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114421#issuecomment-786434056
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably time to try making Dune 2 the default in nixpkgs.
I would mark Dune 1 and any package that strictly depend on it as incompatible with OCaml 4.12.
