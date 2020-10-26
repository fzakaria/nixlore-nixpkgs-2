From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Mon, 26 Oct 2020 20:46:59 +0000
Message-ID: <101265.c716813555@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#issuecomment-716813555
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the goal is to be able to specify the kind of config you have.
Home-manager has started going this way (to my great satisfaction): https://github.com/teto/home/blob/master/nixpkgs/hm/neovim.nix#L91. Endgoal is to have this kind of configuration in makeNeovimConfig without needing a nixos module. 
But I plan to test things first with the home-manager module. My first neovim config revamp was a nightmare to maintain/rebase which is why I prefer to do it more iteratively now.
