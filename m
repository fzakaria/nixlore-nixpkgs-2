From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Thu, 05 Jan 2023 12:42:19 +0000
Message-ID: <208103.c1372167578@nixpkgs.nixlore.dev>
In-Reply-To: <208103@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#issuecomment-1372167578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> neovim tests seems to have issues on master too

Those should be fixed and not be ignored.

```
vimCommandCheckHook
Executing vimCommandCheckHook
neovimRequireCheckHook
Executing neovimRequireCheckHook
=11;?(B(B\documentclass(B{article}
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
building '/nix/store/r7lhvfiqfsk2s0kk898lkvynssvffwja-vim-pack-dir.drv'...
building '/nix/store/4fcynk06885h9vji4wkir851wkhzld1p-packdir-start.drv'...
building '/nix/store/6kmz4r9afcikhfdsh5qgs4yip38v78gb-vim-pack-dir.drv'...
building '/nix/store/87hgl10wvlxzkj5qw4bqpamkkdsgfbka-vim-pack-dir.drv'...
created 1 symlinks in user environment
building '/nix/store/bpi2x4apb8c5bl3wv1sa117wrwdwqxrd-vim-pack-dir.drv'...
building '/nix/store/xmnwdkydkg03dvnsb86vcp6351715d26-neovim-0.8.2-with-opt-plugin.drv'...
building '/nix/store/il11wb77xxkl4kvdqkvk549msdm14pv0-vim-pack-dir.drv'...
created 1 symlinks in user environment
created 1 symlinks in user environment
building '/nix/store/5dz22l830afvkmjyi16s6h5z3w65yxrm-neovim-0.8.2-remote.drv'...
building '/nix/store/whjavgk6d9l9yzhr5srcsv76mmfhak7l-neovim-0.8.2-with-plug.drv'...
created 1 symlinks in user environment
building '/nix/store/vvamvpgpil97gm4rz7g6xdymd423568b-neovim-0.8.2-with-plugins.drv'...
Generating remote plugin manifest
created 1 symlinks in user environment
building '/nix/store/gvjk45ssi4jilk3pjz09b3dp79hvcw2s-neovim-0.8.2-via-override.drv'...
building '/nix/store/zv2mdw7w2zscsyrz8yh9v7n33g88246v-test-neovim-0.8.2-with-opt-plugin.drv'...
Generating remote plugin manifest
Generating remote plugin manifest
Generating remote plugin manifest
building '/nix/store/hxn7zjmgpag4k8ivvkkmlvy67kqzs5n9-test-neovim-0.8.2-with-plug.drv'...
Generating remote plugin manifest
=11;?(BDashboard not found                                                                                
112(B>
=11;?(B112
112(B>
```
