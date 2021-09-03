From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: split helptag generation into a hook
Date: Fri, 03 Sep 2021 16:09:38 +0000
Message-ID: <136601.c912652051@nixpkgs.nixlore.dev>
In-Reply-To: <136601@nixpkgs.nixlore.dev>
References: <136601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136601#issuecomment-912652051
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This passes nixpkgs-review for me except these:
```
3 packages failed to build:
vimPlugins.direnv-vim vimPlugins.minimap-vim vimPlugins.telescope-fzy-native-nvim
```
that seem to fail on master already (so not this PR's fault).
I've rebuilt my config and checked the tags were available and they were. (you can check that vim-startify doc folder has a "tags" file for instance).
