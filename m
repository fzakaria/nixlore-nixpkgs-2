From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.5.3->0.5.4 to support nix 2.9.0
Date: Tue, 31 May 2022 08:41:29 +0000
Message-ID: <175567.c1141846955@nixpkgs.nixlore.dev>
In-Reply-To: <175567@nixpkgs.nixlore.dev>
References: <175567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175567#issuecomment-1141846955
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... I tested it on a fresh machine with the command from the README of ofborg and could not reproduce that issue. I'm very confused. `NIX_PATH=ofborg-nixpkgs-pr=$(pwd) nix-build pkgs/top-level/release.nix -A nix-doc.aarch64-linux --option restrict-eval true --option build-timeout 1800 --argstr system aarch64-linux`
