From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: prefer queries from grammar repo
Date: Tue, 05 Oct 2021 02:48:56 +0000
Message-ID: <140524.c934013374@nixpkgs.nixlore.dev>
In-Reply-To: <140524@nixpkgs.nixlore.dev>
References: <140524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140524#issuecomment-934013374
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem but I don't think this is the right solution
queries should hopefully not have as many breaking changes as things stabilize a bit more

also my neovim healthcheck is not showing any toml breakage on https://github.com/nixos/nixpkgs/tree/82155ff501c7622cb2336646bb62f7624261f6d7, and highlights work on a Cargo.toml
