From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No vimPlugins on unstable channel?
Date: Sun, 06 Jun 2021 19:45:51 +0000
Message-ID: <125898.c855452256@nixpkgs.nixlore.dev>
In-Reply-To: <125898@nixpkgs.nixlore.dev>
References: <125898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125898#issuecomment-855452256
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you suffer from an issue in the generation of your init.vim. It's fixed on master and probably on recent nixos-unstable too. 
The plugins are available, just not loaded by neovim. Make sure to update everything (check https://github.com/NixOS/nixpkgs/pull/124785 for more info).
