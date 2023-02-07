From: "OliverOffing" <OliverOffing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add plenary-nvim as a lua dependency
Date: Tue, 07 Feb 2023 20:32:21 +0000
Message-ID: <215183.c1421406011@nixpkgs.nixlore.dev>
In-Reply-To: <215183@nixpkgs.nixlore.dev>
References: <215183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215183#issuecomment-1421406011
X-GitHub-Login: OliverOffing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will update the commit message.

When trying to build `typescript.nvim` it fails because `plenary.test_harness` isn't available. Adding `luaPackages.plenary` to my `systemPackages` doesn't fix it. Adding `vimPackages.plenary-nvim` to my `programs.neovim.configure.start` also doesn't do it. It seems the `plenary` dependency needs to be injected ahead of time (unless there's a way to tell neovim to build dependencies "in order"?)
