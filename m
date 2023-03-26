From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: prefix version with commit-
Date: Sun, 26 Mar 2023 23:17:02 +0000
Message-ID: <223310.c1484259323@nixpkgs.nixlore.dev>
In-Reply-To: <223310@nixpkgs.nixlore.dev>
References: <223310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223310#issuecomment-1484259323
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/NixOS/nix/blob/e00abd3f566b16bb107d513925cf33b40cca35f4/src/libstore/names.cc#L27) is the logic that determines the name and version, it basically looks for `-[0-9]`, maybe use something like `0.0.0+commit=` or `0.0.0+rev=` instead of `commit`
