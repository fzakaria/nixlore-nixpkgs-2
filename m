From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Sun, 09 Apr 2023 21:02:41 +0000
Message-ID: <225152.c1501213169@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1501213169
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I've submitted a PR to bump luv https://github.com/NixOS/nixpkgs/pull/225499 , have you looked into the required tree-sitter grammars ? we should install them I think . Also have you tried to set doCheck to true on the unwrapped neovim ?  I disabled it from the default build because some tests didn't pass but `make functionaltest` should give a better idea of how well neovim is packaged.
