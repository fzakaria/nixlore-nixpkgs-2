From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Makefile can't find library Imlib2
Date: Sun, 09 Aug 2020 10:46:43 +0000
Message-ID: <94984.c671036311@nixpkgs.nixlore.dev>
In-Reply-To: <94984@nixpkgs.nixlore.dev>
References: <94984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94984#issuecomment-671036311
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't install libraries with nix-env, use nix-shell instead. https://nixos.wiki/wiki/FAQ#I_installed_a_library_but_my_compiler_is_not_finding_it._Why.3F
