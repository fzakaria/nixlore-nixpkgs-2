From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: add static nix via `pkgs.nixStatic`
Date: Sun, 31 Jan 2021 07:42:59 +0000
Message-ID: <104031.c770341483@nixpkgs.nixlore.dev>
In-Reply-To: <104031@nixpkgs.nixlore.dev>
References: <104031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104031#issuecomment-770341483
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that the flake for nix 2.4 offers a 'nix-static' package which is already built by hydra. For my use case, this is sufficient.

We could still merge this PR to have a stable nix release built as well.
