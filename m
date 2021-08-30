From: "sestrella" <sestrella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neon: init at 2021-07-30
Date: Mon, 30 Aug 2021 16:00:48 +0000
Message-ID: <136130.c908464831@nixpkgs.nixlore.dev>
In-Reply-To: <136130@nixpkgs.nixlore.dev>
References: <136130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136130#issuecomment-908464831
X-GitHub-Login: sestrella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I dropped the `vimPlugins: update` commit and just leave the one related to `neon`, you are right I think the `update.py` script is not only adding a new plugin, but it also updates other existing plugins, this is the command I used locally:
```sh
GITHUB_API_TOKEN=<token> ./pkgs/misc/vim-plugins/update.py --add "rafamadriz/neon@main" --proc 2 --debug DEBUG
```
