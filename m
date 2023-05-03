From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] ocamlPackages.ppxlib: use Dune 3
Date: Wed, 03 May 2023 21:46:11 +0000
Message-ID: <229481.c1533795148@nixpkgs.nixlore.dev>
In-Reply-To: <229481@nixpkgs.nixlore.dev>
References: <229481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229481#issuecomment-1533795148
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package failed to build:
ligo

60 packages built:
acgtk advi beluga cmdstan coccinelle comby coqPackages.coq-elpi coqPackages.coq-lsp coqPackages.hierarchy-builder coqPackages.mathcomp-algebra-tactics coqPackages.mathcomp-analysis coqPackages.mathcomp-classical coqPackages.serapi coqPackages.trakt cvehound cvehound.dist dune-release easycrypt eff flitter flow framac fstar glsurf google-drive-ocamlfuse haxe haxePackages.format haxePackages.heaps haxePackages.hlopenal haxePackages.hlsdl hxcpp haxePackages.hxcs haxePackages.hxjava haxePackages.hxnodejs_4 haxe_4_0 haxe_4_1 jackline libbap liquidsoap ocamlformat ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0 ocamlformat_0_22_4 ocamlformat_0_23_0 patdiff python310Packages.bap python310Packages.bap.dist python311Packages.bap python311Packages.bap.dist reason sail-riscv-rv32 sail-riscv-rv64 satysfi soupault stanc stog wayland-proxy-virtwl why3
```

`ligo` also fails on master, so LGTM.
