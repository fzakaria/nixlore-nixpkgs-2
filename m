From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: improve vim plugin updater: per-plugin update (+ add it as a flake.nix application ?)
Date: Mon, 27 Feb 2023 13:36:23 +0000
Message-ID: <218584.c1446337185@nixpkgs.nixlore.dev>
In-Reply-To: <218584@nixpkgs.nixlore.dev>
References: <218584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218584#issuecomment-1446337185
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am starting a PR to add subcommands (update.py add / update.py update), this will help making the CLI evolve. For instance I would like to run `update.py update plenary.nvim ` to update ONLY 'plenary.nvim'.  
`update.py add plugin1.vim` should just add the plugin without updating everything.
