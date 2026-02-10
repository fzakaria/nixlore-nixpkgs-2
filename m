From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacevim
Date: Tue, 10 Feb 2026 13:48:25 +0000
Message-ID: <176980.c3877730407@nixpkgs.nixlore.dev>
In-Reply-To: <176980@nixpkgs.nixlore.dev>
References: <176980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176980#issuecomment-3877730407
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wsdjeg/SpaceVim got archived (not sure why). I think we should remove it @PerchunPak (as maintainer).
In general I wouldn't recommand using a neovim distribution, and on nixos it's even harder. 

Distributions are nice to showcase what's possible/doable but they dont work in the long run. If you insist on using one, a nix-specific one should be easier, nvf has nice defaults for instnace https://nvf.notashelf.dev, and https://github.com/nix-community/nixvim probably has some default configs as well.
