From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff-lsp: init at 0.0.18
Date: Fri, 03 Mar 2023 10:08:06 +0000
Message-ID: <216841.c1453281050@nixpkgs.nixlore.dev>
In-Reply-To: <216841@nixpkgs.nixlore.dev>
References: <216841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216841#issuecomment-1453281050
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to reintroduce Ruff as a Python package. Ruff is already available in `nixpkgs` [here](https://github.com/NixOS/nixpkgs/blob/c9f7c4726097d3099cf259bfc2151584a3892d96/pkgs/development/tools/ruff/default.nix#L10). #214720 adds `ruff-lsp` using the current Ruff package.
