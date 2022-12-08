From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-zettel: init at 2022-09-05
Date: Thu, 08 Dec 2022 21:52:33 +0000
Message-ID: <205178.c1343420035@nixpkgs.nixlore.dev>
In-Reply-To: <205178@nixpkgs.nixlore.dev>
References: <205178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205178#issuecomment-1343420035
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge conflict should be gone if sync the branch and run the update script again

> Should I drop the commit that updates the tree-sitter grammars?

Yes

> Should I also tag this PR with a backport tag to include this plugin in the next nixos release?

The backport bot wouldn't work in this case since the release branch is out of sync with master. If you are want to use it on a stable branch, it would have to be manually backported by cherry-picking the `vimPlugins.vim-zettel: init at 2022-09-05` commit

> Should I also add myself to the contributors list?

You don't have to, but if you want to do so, feel free to add yourself to the maintainers in a separate commit. You would need to explicitly add yourself as a maintainer of the package you want to maintain as well
