From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-rocks-move-data: fix missing doc tags on luaPackages neovim plugins
Date: Mon, 13 Mar 2023 21:26:11 +0000
Message-ID: <220474.c1466985925@nixpkgs.nixlore.dev>
In-Reply-To: <220474@nixpkgs.nixlore.dev>
References: <220474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220474#issuecomment-1466985925
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the update, could you add a test for this in pkgs/applications/editors/neovim/tests/default.nix ? trying to open the help tag then quit for instance. I am planning some lua changes that may break the behavior (unwillingly) so the test would definitely help.
