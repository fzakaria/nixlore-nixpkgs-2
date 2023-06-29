From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prefetch-npm-deps: use isahc instead of ureq
Date: Thu, 29 Jun 2023 11:20:57 +0000
Message-ID: <240419.c1612937298@nixpkgs.nixlore.dev>
In-Reply-To: <240419@nixpkgs.nixlore.dev>
References: <240419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240419#issuecomment-1612937298
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. I've built npm package successfully. What I did:

* Run `nix repl github:NixOS/nixpkgs/d0ae6f88dac6573d72e796bc77a272f872760617#legacyPackages.x86_64-linux`
* `:bl vscode-langservers-extracted.override {vscode=pkgs.vscodium;}`

Package was built successfully. SSL part (ignoring SSL certificates completely if output hash is known) also works (my proxy intercepts ssl certificates, so cacert from nixpkgs wouldn't work).
