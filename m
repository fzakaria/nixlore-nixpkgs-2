From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: Refactor coc-* plugins and fix coc-go
Date: Fri, 04 Sep 2020 13:58:14 +0000
Message-ID: <96993.c687162590@nixpkgs.nixlore.dev>
In-Reply-To: <96993@nixpkgs.nixlore.dev>
References: <96993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96993#issuecomment-687162590
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they'll still be available in `vimPlugins`. What this does is removes the non-compiled versions, since they were overriden anyway, and changes the way they are added to `vimPlugins` in `overrides.nix` to reduce duplication.
