From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins: add wiki.nvim, wiki-ft.nvim, etc.
Date: Wed, 10 May 2023 23:33:05 +0000
Message-ID: <231180.c1542933706@nixpkgs.nixlore.dev>
In-Reply-To: <231180@nixpkgs.nixlore.dev>
References: <231180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231180#issuecomment-1542933706
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please use the update script to add these plugins

```bash
pkgs/applications/editors/vim/plugins/update.py add lervag/wiki-ft.vim lervag/wiki.vim ...
```

also a few of the plugins you tried to add are already packaged
