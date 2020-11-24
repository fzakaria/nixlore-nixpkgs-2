From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: init at 4.2.0
Date: Tue, 24 Nov 2020 11:49:00 +0000
Message-ID: <104735.c732897380@nixpkgs.nixlore.dev>
In-Reply-To: <104735@nixpkgs.nixlore.dev>
References: <104735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104735#issuecomment-732897380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104735` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lumo

  5 packages built:

- bat-extras.prettybat
- iosevka
- vimPlugins.YouCompleteMe
- vscode-extensions.matklad.rust-analyzer
- ycmd

lump:
```
/bin/sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
```
