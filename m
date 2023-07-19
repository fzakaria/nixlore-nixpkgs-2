From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Wed, 19 Jul 2023 10:27:40 +0000
Message-ID: <241518.c1641832142@nixpkgs.nixlore.dev>
In-Reply-To: <241518@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#issuecomment-1641832142
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to add any invalid path. If we set `config.nix.settings.use-xdg-base-directories`, `~/.nix-profile` shouldn't be used.

`~/.nix-profile` acts as a stable "proxy". It can be easily "consumed" even by GUI apps that are not aware of some env var set through your shells RC files.
