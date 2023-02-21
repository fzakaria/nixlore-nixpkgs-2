From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: remove vim-addon-manager support
Date: Tue, 21 Feb 2023 23:05:31 +0000
Message-ID: <179039.c1439207575@nixpkgs.nixlore.dev>
In-Reply-To: <179039@nixpkgs.nixlore.dev>
References: <179039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179039#issuecomment-1439207575
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto sorry for the thread necromancy, but i just wanted to point out that the [`vim-utils.nix` comments](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/editors/vim/plugins/vim-utils.nix#L83-L126) still (as of both `nixos-22.11` [and `master`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/vim-utils.nix#L83-L126)) reference adding plugins via `vam`.  Might want to update those examples.  I'm willing to try, but i admittedly don't understand how the current plugin options work, so it'll take me some time to learn it.

(Ran into this updating my (private repo) system flake to nixos-22.11 and it suddenly is warning about my use of `vam`).
