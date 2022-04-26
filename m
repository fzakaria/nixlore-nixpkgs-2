From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run disabled by default on NixOS 22.05
Date: Tue, 26 Apr 2022 19:08:38 +0000
Message-ID: <170465.c1110152615@nixpkgs.nixlore.dev>
In-Reply-To: <170465@nixpkgs.nixlore.dev>
References: <170465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170465#issuecomment-1110152615
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix` now points to `nix_2_8` while on 21.11 it still pointed to `nix_2_3`
see https://discourse.nixos.org/t/nix-2-4-and-what-s-next/16257 from november of last year for some more info

if you enable `nix-command` then you'll be able to do
`nix run -f '<nixpkgs>' geekbench`

if you don't want to enable it you'll have to use the legacy commands
`nix-shell -p geekbench --command geekbench`
