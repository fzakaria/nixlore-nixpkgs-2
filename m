From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vim tridactyl
Date: Thu, 03 Nov 2022 22:44:23 +0000
Message-ID: <199042.c1302761307@nixpkgs.nixlore.dev>
In-Reply-To: <199042@nixpkgs.nixlore.dev>
References: <199042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199042#issuecomment-1302761307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * vimPlugins.flake8-vim
> * vimPlugins.python-mode
> * vimPlugins.tabnine-vim

If you take a look at the diff then all of those only changed hashes, not revs, so I assume the hash was unstable already before this.
All of them have in common that they use submodules which can be a source for none reproducibility.
