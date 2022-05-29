From: "karakunai" <karakunai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vimplugin update to fix coc
Date: Sun, 29 May 2022 19:30:31 +0000
Message-ID: <175324.c1140510235@nixpkgs.nixlore.dev>
In-Reply-To: <175324@nixpkgs.nixlore.dev>
References: <175324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175324#issuecomment-1140510235
X-GitHub-Login: karakunai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also run into that error and went straight to patch `coc-nvim` locally as a temporary solution. The patches needed to get `coc-nvim` to build properly:
1. https://github.com/neoclide/coc.nvim/commit/45828e407de419f73cee3e5f8d59a4cbbc2274e6.patch 
2. https://github.com/neoclide/coc.nvim/commit/4524ef1f174fd6ece7eb6a1f7ee07e3a7afbe3f9.patch

Edit: I do not use `home-manager`, just a global `configuration.nix` + `hardware-configuration.nix`. This is unrelated to `home-manager` I hope.

Edit: I'm on `unstable`.
