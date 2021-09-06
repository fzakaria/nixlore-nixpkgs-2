From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] vimPackages: update, add multiple packages
Date: Mon, 06 Sep 2021 08:27:18 +0000
Message-ID: <136683.c913452984@nixpkgs.nixlore.dev>
In-Reply-To: <136683@nixpkgs.nixlore.dev>
References: <136683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136683#issuecomment-913452984
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this triggers
```
note: keeping build directory '/tmp/nix-build-vimplugin-sqlite.lua-2021-09-03.drv-1'
error: builder for '/nix/store/jgsg1wpif6sr1w1vr5j4xhqibfr5vipc-vimplugin-sqlite.lua-2021-09-03.drv' failed with exit code 1;
       last 6 log lines:
       > Sourcing vim-gen-doc-hook
       > unpacking sources
       > unpacking source archive /nix/store/jgnbkd1w53fp71abh1yjkffbb9i7dp7i-source
       > source root is source
       > patching sources
       > substitute(): ERROR: file 'lua/sql/defs.lua' does not exist
       For full logs, run 'nix log /nix/store/jgsg1wpif6sr1w1vr5j4xhqibfr5vipc-vimplugin-sqlite.lua-2021-09-03.drv'.
       ```
