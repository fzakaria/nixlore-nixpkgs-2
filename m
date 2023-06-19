From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add git to phpactor neovim plugin
Date: Mon, 19 Jun 2023 06:37:48 +0000
Message-ID: <238520.c1596594341@nixpkgs.nixlore.dev>
In-Reply-To: <238520@nixpkgs.nixlore.dev>
References: <238520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238520#issuecomment-1596594341
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this only occurs if `git` is not installed globally. But still it would make sense to add it, wouldn't it?

I include phpactor like this:
```
        require('lspconfig').phpactor.setup({
          cmd = {
            '${pkgs.phpactor}/bin/phpactor',
            'language-server',
          },
        })
```

As I don't want to clutter my global PATH. Adding the global package and calling setup() without arguments doesn't end in missing git.
