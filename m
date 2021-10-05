From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: prefer queries from grammar repo
Date: Tue, 05 Oct 2021 11:59:36 +0000
Message-ID: <140524.c934342687@nixpkgs.nixlore.dev>
In-Reply-To: <140524@nixpkgs.nixlore.dev>
References: <140524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140524#issuecomment-934342687
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try "foo\nbar" = "foo\nbar". The key string can not highlighted on nvim 0.5.

thats a little concerning. that would make testing updates a lot harder if things slip through healthcheck

> So do you think we should stick on nvim-treesitter's queries and submit fixes to it when something mismatched?

yes. We can also have nvim-treesitter figure out a way to just use the queries from upstream when they provide it
