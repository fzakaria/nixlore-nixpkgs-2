From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Tue, 08 Aug 2023 17:18:33 +0000
Message-ID: <247022.c1670012292@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1670012292
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything except broken packages should build now. Here's the latest build report on x86_64-darwin:
```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 247022"
<snip>
3 packages marked as broken and skipped:
flitter glsurf liquidsoap

43 packages built:
acgtk advi alt-ergo beluga coccinelle comby coqPackages.coq-elpi coqPackages.coq-lsp coqPackages.hie
rarchy-builder coqPackages.mathcomp-algebra-tactics coqPackages.mathcomp-analysis coqPackages.mathco
mp-classical coqPackages.mathcomp-infotheo coqPackages.serapi coqPackages.trakt cvehound cvehound.di
st dune-release easycrypt eff flow framac fstar jackline libbap ocamlformat ocamlformat_0_19_0 ocaml
format_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0 ocamlformat_0_22_4 ocamlformat_0_23_0 ocamlforma
t_0_24_1 ocamlformat_0_25_1 patdiff python310Packages.bap python310Packages.bap.dist python311Packag
es.bap python311Packages.bap.dist reason satysfi soupault why3
```
