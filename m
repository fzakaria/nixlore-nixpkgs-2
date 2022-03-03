From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Thu, 03 Mar 2022 12:51:20 +0000
Message-ID: <161344.c1058010725@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#issuecomment-1058010725
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be the same thing right?
```
➜  nixpkgs git:(master)  nix-shell -I ./default.nix -p ocaml-ng.ocamlPackages_4_12.findlib ocaml-ng.ocamlPackages_4_12.apron
[nix-shell:~/dev/nixpkgs]$ ocamlfind query -r apron
/nix/store/mps7hcb0qp7cf4l5k582asxwxhdl08kx-ocaml-4.12.0/lib/ocaml
/nix/store/mps7hcb0qp7cf4l5k582asxwxhdl08kx-ocaml-4.12.0/lib/ocaml
/nix/store/hiisfrrljwbj99h4q0spqizzj2xgr7c5-ocaml4.12.0-mlgmpidl-1.2.12/lib/ocaml/4.12.0/site-lib/gmp
/nix/store/lf0cyn31apa7yi2f25w6dih528cjbn3d-ocaml4.12.0-apron-0.9.13-dev/lib/ocaml/4.12.0/site-lib/apron
/nix/store/lf0cyn31apa7yi2f25w6dih528cjbn3d-ocaml4.12.0-apron-0.9.13-dev/lib/ocaml/4.12.0/site-lib/apron
```
