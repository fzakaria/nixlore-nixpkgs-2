From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Fri, 24 Mar 2023 18:42:44 +0000
Message-ID: <222907.c1483256850@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1483256850
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also adjust the tests, which still assume init.vim.

https://github.com/NixOS/nixpkgs/blob/9af5c719fa2653e40201bd63e9b158c7669e934b/pkgs/applications/editors/neovim/tests/default.nix#L76
