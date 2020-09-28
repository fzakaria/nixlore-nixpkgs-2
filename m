From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Mon, 28 Sep 2020 12:06:36 +0000
Message-ID: <98506.c699965534@nixpkgs.nixlore.dev>
In-Reply-To: <98506@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#issuecomment-699965534
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the reviews, I tried to address them. I used to be adamant about home-manager and nixos modules convergence but it's clear it's not happening anytime soon. Thus I don't think it's a problem if they diverge (I kinda keep an eye on both). My goal is to let the module remain a thin interface wrapper around better vim-utils.nix functions. Having a module in the same repository as the utilities makes the task easier IMO (and we may experiment a bit more in HM).
