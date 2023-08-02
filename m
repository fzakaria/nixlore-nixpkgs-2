From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.overseer-nvim: init at 2023-07-30
Date: Wed, 02 Aug 2023 11:40:42 +0000
Message-ID: <246470.c1662054467@nixpkgs.nixlore.dev>
In-Reply-To: <246470@nixpkgs.nixlore.dev>
References: <246470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246470#issuecomment-1662054467
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what if you add busted to `checkInputs` and `checkPhase = "busted tests/"` ? 
They run the tests like this:
https://github.com/stevearc/overseer.nvim/blob/4f8ea3487cbbea8f6b477a6af13c6c6e2f7ff6fd/justfile#L6C1-L8C27

Not blocking since the lua testing infra might not be what it should be but I want to make known what is possible.
https://github.com/stevearc/overseer.nvim is a good candidate for https://github.com/nvim-neorocks/luarocks-tag-release too
