From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Thu, 30 Sep 2021 16:29:06 +0000
Message-ID: <137829.c931478749@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-931478749
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what is `pkgs.unstable`?
if it is nixpkgs, it should probably be `pkgs.unstable.neovim-unwrapped` instead
https://github.com/nix-community/home-manager/blob/959217e51dbd07d0de6dcbddfbfcb4f2efdc0c1e/modules/programs/neovim.nix#L146
setting it to a wrapped neovim will cause double wrapping
