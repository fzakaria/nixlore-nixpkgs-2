From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.minimap-vim: init at 2021-01-04
Date: Fri, 29 Jan 2021 12:50:18 +0000
Message-ID: <111150.c769786510@nixpkgs.nixlore.dev>
In-Reply-To: <111150@nixpkgs.nixlore.dev>
References: <111150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111150#issuecomment-769786510
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I manually put code-minimap into the PATH, it works just fine.

If I just add it to vim as a plugin, I get the following error. I assume the substitution did not work as expected.

```
/nix/store/...-vimplugin-minimap-vim-2021-01-04/share/vim-plugins/minimap-vim/bin/minimap_generator.sh: line 19: code-minimap: command not found^@
```

To reproduce the error: Open vim and run `:Minimap`.
