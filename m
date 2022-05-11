From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVimPlugin: check that neovim can require the module.
Date: Wed, 11 May 2022 15:53:59 +0000
Message-ID: <171064.c1123957823@nixpkgs.nixlore.dev>
In-Reply-To: <171064@nixpkgs.nixlore.dev>
References: <171064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171064#issuecomment-1123957823
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation is to prevent breakage in neovim lua plugins when refactoring the lua ecosystem and automated dependency management of lua plugins. Seems to work here + passed nixpkgs-reviews (modulo the errors on master) so I am asking for reviews.
