From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bump luarocks packages
Date: Wed, 18 Oct 2023 22:11:48 +0000
Message-ID: <258819.c1769472516@nixpkgs.nixlore.dev>
In-Reply-To: <258819@nixpkgs.nixlore.dev>
References: <258819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258819#issuecomment-1769472516
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current status: 
```
32 packages marked as broken and skipped:
lua51Packages.digestif lua51Packages.lmpfrlib lua52Packages.digestif lua52Packages.gitsigns-nvim lua52Packages.lmpfrlib lua52Packages.telescope-manix lua52Packages.telescope-nvim lua53Packages.gitsigns-nvim lua53Packages.telescope-manix lua53Packages.telescope-nvim lua54Packages.cyan lua54Packages.gitsigns-nvim lua54Packages.haskell-tools-nvim lua54Packages.http lua54Packages.ldoc lua54Packages.luaevent lua54Packages.lush-nvim lua54Packages.nvim-cmp lua54Packages.plenary-nvim lua54Packages.readline lua54Packages.sqlite lua54Packages.teal-language-server lua54Packages.telescope-manix lua54Packages.telescope-nvim lua54Packages.tl luaPackages.digestif luaPackages.gitsigns-nvim luaPackages.lmpfrlib luaPackages.telescope-manix luaPackages.telescope-nvim luajitPackages.digestif luajitPackages.lmpfrlib

12 packages failed to build:
lua51Packages.lua-resty-openidc lua51Packages.std-normalize luaPackages.lua-resty-openidc luaPackages.std-normalize lua53Packages.lua-resty-openidc lua53Packages.std-normalize lua54Packages.lua-resty-openidc lua54Packages.std-normalize luajitPackages.lua-resty-openidc luajitPackages.std-normalize nelua openrussian-cli

1889 packages built:
```

I am tempted to merge this as is, as among the build failures, I am pretty sure most of them already fail on master, and it's simpler to fix the leaf packages with small rebuilds on master.
