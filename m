From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: add stdenvBootstrapTools to top-level.nix
Date: Mon, 18 Jul 2022 20:14:28 +0000
Message-ID: <168650.c1188256859@nixpkgs.nixlore.dev>
In-Reply-To: <168650@nixpkgs.nixlore.dev>
References: <168650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1188256859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiled bootstrapTools [seem unaffected](https://hydra.nixos.org/build/182757245).

The job name for cross-built bootstrap tools is `bootstrapTools` rather than `stdenvBootstrapTools`.  This corroborates trofi's hypothesis.
