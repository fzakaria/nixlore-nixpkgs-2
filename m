From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No vimPlugins on unstable channel?
Date: Mon, 07 Jun 2021 21:04:15 +0000
Message-ID: <125898.c856255961@nixpkgs.nixlore.dev>
In-Reply-To: <125898@nixpkgs.nixlore.dev>
References: <125898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125898#issuecomment-856255961
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just `cat $(readlink -f $(which nvim))` and follow the generated config (`-u /nix/store/xxxx-init.vim`) and  it will show you the plugins it loads (or within vim type `:scriptnames`)
