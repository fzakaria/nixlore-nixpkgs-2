From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-agda: init at 2022-03-01
Date: Sun, 21 May 2023 23:33:38 +0000
Message-ID: <232992.c1556327714@nixpkgs.nixlore.dev>
In-Reply-To: <232992@nixpkgs.nixlore.dev>
References: <232992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232992#issuecomment-1556327714
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nvim-treesitter's tests are failing because we were on a commit when a language's queries were [added](https://github.com/nvim-treesitter/nvim-treesitter/commit/8e817bebf9184cab6c59205e1aed3fdce11c8c51) but the bot didn't [catch up](https://github.com/nvim-treesitter/nvim-treesitter/commit/18c393108eb61c2d5157815b9af0e8f5b75c5109) and add it to the lock file yet. This shouldn't be an issue any more once we rerun the udpate script
