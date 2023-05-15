From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ruff-lsp: 0.0.24 -> 0.0.27
Date: Mon, 15 May 2023 11:05:51 +0000
Message-ID: <231968.rc1193681006@nixpkgs.nixlore.dev>
In-Reply-To: <231968.rc1193657845@nixpkgs.nixlore.dev>
References: <231968@nixpkgs.nixlore.dev> <231968.rc1193657845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231968#discussion_r1193681006
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruff-lsp/default.nix b/pkgs/development/python-modules/ruff-lsp/default.nix

Can you bring that issue upstream? Maybe the author knows what's up.

It looks like the `diagnostics` list stays empty on Linux.
