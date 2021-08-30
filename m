From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neon: init at 2021-07-30
Date: Mon, 30 Aug 2021 19:05:42 +0000
Message-ID: <136130.c908608485@nixpkgs.nixlore.dev>
In-Reply-To: <136130@nixpkgs.nixlore.dev>
References: <136130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136130#issuecomment-908608485
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vim-clap has a rust package specified in `overrides.nix` that needs to have its `cargoSha256` updated. `update.py` currently doesn't handle that so it needs to be manually updated
