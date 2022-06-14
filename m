From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Tue, 14 Jun 2022 12:34:08 +0000
Message-ID: <177632.c1155125129@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1155125129
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you using some variant of vim?

It's neovim.

I'm using this flake: https://git.sr.ht/~whynothugo/dotfiles/tree/7e106262/item/v/flake.nix

I've added  `pkgs.go` to line 19 for debugging this too.

> what does :echo $GOPROXY say?

`direct`
