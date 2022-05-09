From: "joaomsa" <joaomsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim missing libstdc++.so.6
Date: Mon, 09 May 2022 16:01:56 +0000
Message-ID: <130152.c1121288091@nixpkgs.nixlore.dev>
In-Reply-To: <130152@nixpkgs.nixlore.dev>
References: <130152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130152#issuecomment-1121288091
X-GitHub-Login: joaomsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution for me was to use the nixpkgs gcc instead of my system one:
`nix-shell -p gcc --run 'nvim -c TSUpdate all'`

For more details see:
https://discourse.nixos.org/t/problem-with-neovim-treesitter-go-on-nix/9420/2
