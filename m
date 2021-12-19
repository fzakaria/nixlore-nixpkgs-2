From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.vim-colorschemes have hash mismatch
Date: Sun, 19 Dec 2021 17:51:08 +0000
Message-ID: <151350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151350
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```
:; nix-build -A vimPlugins.vim-colorschemes
these 2 derivations will be built:
  /nix/store/03k8iyms9hadvk2a8csalqhnlr3s7nb3-source.drv
  /nix/store/8ifriy2q0mymvs2iip7pwmziqqd3iqyg-vimplugin-vim-colorschemes-2020-05
-15.drv
building '/nix/store/03k8iyms9hadvk2a8csalqhnlr3s7nb3-source.drv'...


trying https://github.com/flazz/vim-colorschemes/archive/fd8f122cef604330c96a6a6
e434682dbdfb878c9.tar.gz
trying https://github.com/flazz/vim-colorschemes/archive/fd8f122cef604330c96a6a6
e434682dbdfb878c9.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
                                 Dload  Upload   Total   Spent    Left  Speed
100   164  100   164    0     0   1197      0 --:--:-- --:--:-- --:--:--  1205
100   164  100   164    0     0   1197      0 --:--:-- --:--:-- --:--:--  1205
100 1216k    0 1216k    0     0  1547k      0 --:--:-- --:--:-- --:--:-- 2826k
100 1216k    0 1216k    0     0  1547k      0 --:--:-- --:--:-- --:--:-- 2826k
unpacking source archive /build/fd8f122cef604330c96a6a6e434682dbdfb878c9.tar.gz
unpacking source archive /build/fd8f122cef604330c96a6a6e434682dbdfb878c9.tar.gz
hash mismatch in fixed-output derivation '/nix/store/2r0hrjgnhb8nyf5zh0gn8xwyqxa
zrg9f-source':
  wanted: sha256:0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5
  got:    sha256:1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416
cannot build derivation '/nix/store/8ifriy2q0mymvs2iip7pwmziqqd3iqyg-vimplugin-v
im-colorschemes-2020-05-15.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8ifriy2q0mymvs2iip7pwmziqqd3iqyg-vimplugin-vim-color
schemes-2020-05-15.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151350
