From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sun, 20 Jun 2021 17:07:03 +0000
Message-ID: <126703.c864584024@nixpkgs.nixlore.dev>
In-Reply-To: <126703@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#issuecomment-864584024
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. What else should be there?

I was expecting `stdlib-shims` to be there too.
I don't know why `framac` is not working.
Even with `stdlib-shims` in ocamlgraph's buildInputs and propagatedBuildInputs.

Still errors:
```
package-ocamlPackages-ocamlgraph-2.0.0 $ nix build .#framac
package-ocamlPackages-ocamlgraph-2.0.0 $ ./result/bin/frama-c
[kernel] User Error: [findlib] package 'stdlib-shims' not found (required by `ocamlgraph')
```

Adding `stdlib-shims` to `framac` package does not seem right. But I still tried it and did not work too! Weird.

Can you reproduce such problem?
