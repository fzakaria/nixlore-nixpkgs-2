From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocaml-ng.ocamlPackages=5F5=5F0.ocaml:_init_at_5?= =?utf-8?q?.0.0-=CE=B21?=
Date: Mon, 17 Oct 2022 01:54:05 +0000
Message-ID: <196150.r1143409897@nixpkgs.nixlore.dev>
In-Reply-To: <196150@nixpkgs.nixlore.dev>
References: <196150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196150#pullrequestreview-1143409897
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried to build on x86_64-darwin and we get caught by this bug https://github.com/ocaml/ocaml/issues/11376. I think we should add broken here https://github.com/NixOS/nixpkgs/blob/af34e3be8c7d11b89779ccb5617c0c5f843dda6b/pkgs/development/compilers/ocaml/generic.nix#L140 to avoid hydra trying to build it.

Reviewed-by: Et7f3 <Et7f3@users.noreply.github.com>
