From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for '/nix/store/5j3l8lpk4s6l80bw9jip3x0pld1kgfj4-luv-1.43.0-0.drv' failed with exit code 1;
Date: Wed, 06 Apr 2022 20:33:39 +0000
Message-ID: <167573.c1090764760@nixpkgs.nixlore.dev>
In-Reply-To: <167573@nixpkgs.nixlore.dev>
References: <167573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167573#issuecomment-1090764760
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are using a neovim from another repo so you should report the issue over there. Can you build neovim from unstable ?

the nix-community flake does `neovim-flake.inputs.nixpkgs.follows = "nixpkgs";` which means "let's try our luck and see if that can compile".
