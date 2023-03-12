From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Sun, 12 Mar 2023 21:25:14 +0000
Message-ID: <220894.c1465303627@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1465303627
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also for OCaml 5.0.0:

```bash
$ nix-build -A ocaml-ng.ocamlPackages_5_0.ocaml
/nix/store/w1fajhvfkhma5g5d1m62iqjnag46n78h-ocaml-5.0.0
```

Though I don't think Hydra will build anything in `ocaml-ng.ocamlPackages_latest` at the moment.
