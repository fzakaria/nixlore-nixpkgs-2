From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Sat, 12 Aug 2023 11:21:31 +0000
Message-ID: <247022.c1675861273@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1675861273
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest build report on x86_64-linux:

```
51 packages built:
acgtk advi alt-ergo beluga coccinelle comby coqPackages.coq-elpi coqPackages.coq-lsp coqPackages.hierarchy-builder coqPackages.mathcomp-algebra-tactics coqPackages.mathcomp-analysis coqPackages.mathcomp-classical coqPackages.mathcomp-infotheo coqPackages.serapi coqPackages.trakt cvehound cvehound.dist dune-release easycrypt eff flitter flow framac fstar glsurf hol_light jackline libbap liquidsoap merge-fmt ocamlformat ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0 ocamlformat_0_22_4 ocamlformat_0_23_0 ocamlformat_0_24_1 ocamlformat_0_25_1 patdiff python310Packages.bap python310Packages.bap.dist python311Packages.bap python311Packages.bap.dist reason sail-riscv-rv32 sail-riscv-rv64 satysfi soupault wayland-proxy-virtwl why3
```

@vbgl  torch seems to build fine on tip, I left the tests enabled.
