From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Mon, 21 Sep 2020 21:10:17 +0000
Message-ID: <97781.c696378822@nixpkgs.nixlore.dev>
In-Reply-To: <97781@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#issuecomment-696378822
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that other projects using `mkYarnPackage` have all 3 files committed so I gather I am not the first to run into this issue. For example `codimd`:
https://github.com/NixOS/nixpkgs/tree/75ee18766ac52a97df1dc55a11a2d44cb0e68d0e/pkgs/servers/web-apps/codimd

So I guess I have to commit the generated `yarn.nix` file too. One question I have is where to put these files. Should I create a new folder in `pkgs/misc/vim-plugins` for plugins that are manually created and have extra files? Maybe `pkgs/misc/vim-plugins/plugins/markdown-preview/`?
