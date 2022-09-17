From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim opt packages are put in start directory
Date: Sat, 17 Sep 2022 22:15:09 +0000
Message-ID: <191614.c1250148382@nixpkgs.nixlore.dev>
In-Reply-To: <191614@nixpkgs.nixlore.dev>
References: <191614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191614#issuecomment-1250148382
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ha yeah I think that's here: 
https://github.com/NixOS/nixpkgs/blob/6560d311d5cdcc4e2c6a9fb3b9c8fad6bcfef747/pkgs/applications/editors/neovim/utils.nix#L173 calls https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/utils.nix#L33 but loses the "optional" character of the plugin. 
Interested in fixing that @ObsidianChickenz ? would be nice to test this as well.
