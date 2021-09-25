From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zola doesn't build on my M1 Darwin
Date: Sat, 25 Sep 2021 04:08:13 +0000
Message-ID: <139208.c927006837@nixpkgs.nixlore.dev>
In-Reply-To: <139208@nixpkgs.nixlore.dev>
References: <139208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139208#issuecomment-927006837
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>>> $ nix-shell -p zola
error: missing bootstrap url for platform aarch64-apple-darwin
(use '--show-trace' to show detailed location information)

is coming from https://github.com/NixOS/nixpkgs/blob/2491eb3bdcaf23a2af625d8698470f2a0eac6e72/pkgs/development/compilers/rust/bootstrap.nix#L8

and since the flake works you should update your channels
