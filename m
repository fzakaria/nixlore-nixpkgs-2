From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run disabled by default on NixOS 22.05
Date: Tue, 26 Apr 2022 21:08:47 +0000
Message-ID: <170465.c1110250864@nixpkgs.nixlore.dev>
In-Reply-To: <170465@nixpkgs.nixlore.dev>
References: <170465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170465#issuecomment-1110250864
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the options are either
- Set `experimental-features = nix-command flakes` by default
- Continue shipping Nix 2.3 by default until Nix 3.0 with a stabilized new CLI and stabilized flakes is released
