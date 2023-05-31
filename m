From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-julia-cell: init at 2020-08-04
Date: Wed, 31 May 2023 13:20:54 +0000
Message-ID: <234946.c1570224945@nixpkgs.nixlore.dev>
In-Reply-To: <234946@nixpkgs.nixlore.dev>
References: <234946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234946#issuecomment-1570224945
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nvim-treesitter's tests are failing because we were on a commit when a language's queries were added but the bot didn't catch up and add it to the lock file yet. I will merge #235055 since that one is ready, afterwards you can re-run the update script and it should be good to go
