From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn fails to build
Date: Fri, 28 Oct 2022 06:20:10 +0000
Message-ID: <197894.c1294514583@nixpkgs.nixlore.dev>
In-Reply-To: <197894@nixpkgs.nixlore.dev>
References: <197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197894#issuecomment-1294514583
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` will be using NIX_PATH to find nixpkgs.  On mine that's `nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos`.  `sudo nix-channel --list` shows me it's using `nixos https://nixos.org/channels/nixos-22.05`, which has a working version of `omnisharp-roslyn`.  Can you find out which nixpkgs your `nix-shell` is using?  You can also try adding `-v` to see what it evaluates.
