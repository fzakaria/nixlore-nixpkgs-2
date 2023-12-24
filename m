From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 24 Dec 2023 15:16:05 +0000
Message-ID: <246923.c1868539685@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#issuecomment-1868539685
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small note for myself: MANPATH will not be set if cfg.manPath is a blank list:

https://github.com/NixOS/nixpkgs/blob/b141712299da1e5b5a91b5d738e8cd36f2a9edcf/nixos/modules/config/shells-environment.nix#L17-L20
