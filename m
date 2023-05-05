From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish completion generator aarch64 cross-compile
Date: Fri, 05 May 2023 18:22:35 +0000
Message-ID: <230000.c1536616193@nixpkgs.nixlore.dev>
In-Reply-To: <230000@nixpkgs.nixlore.dev>
References: <230000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230000#issuecomment-1536616193
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in
https://github.com/NixOS/nixpkgs/blob/73783c45e1f9517f12911754b19bdcb313db663b/nixos/modules/programs/fish.nix#L274

the `${pkgs.python3.interpreter}` should be `${pkgs.python3.pythonForBuild.interpreter}`
