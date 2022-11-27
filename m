From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-zsh-completions: remove broken _nix completion function
Date: Sun, 27 Nov 2022 08:38:35 +0000
Message-ID: <202750.c1328196846@nixpkgs.nixlore.dev>
In-Reply-To: <202750@nixpkgs.nixlore.dev>
References: <202750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202750#issuecomment-1328196846
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-zsh-completions` contains only completions for Nix-related tools such as `nix-build`, `nix-channel`, `nixos-rebuild`, `nixpkgs-review`, etc. `zsh-completions` contain many completion functions, but none is nix-related. So ideally, one wants to use both.
