From: "jack-michaud" <jack-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Tue, 20 Sep 2022 13:01:54 +0000
Message-ID: <189838.c1252322317@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1252322317
X-GitHub-Login: jack-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that solution still pick up your declaratively installed tree sitters?

Unfortunately no -- I specify my treesitter plugins via `ensure_installed` in the treesitter config.

Another drawback to this approach is that the treesitter parsers seem to re-install every time I open nvim (not sure if @portothree is seeing this too?) - but this may be a separate treesitter bug.
