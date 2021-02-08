From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable does not set the `backspace` option
Date: Mon, 08 Feb 2021 11:07:12 +0000
Message-ID: <112150.c775064790@nixpkgs.nixlore.dev>
In-Reply-To: <112150@nixpkgs.nixlore.dev>
References: <112150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112150#issuecomment-775064790
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`:h 'backspace'` shows it's empty by default on vim` (it's set in defaults.vim I think but that thing is a complete mess). I dont think it's nix's role to override that default. As a datapoint, neovim sets backspace to "indent,eol,start" by default so you may want to use that instead.
