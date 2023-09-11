From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxychains: add package option
Date: Mon, 11 Sep 2023 05:04:27 +0000
Message-ID: <222667.c1713170741@nixpkgs.nixlore.dev>
In-Reply-To: <222667@nixpkgs.nixlore.dev>
References: <222667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222667#issuecomment-1713170741
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try `programs.proxychains.package = pkgs.proxychains-ng;`.
`pkgs.proxychains-ng` has a zsh completion script `_proxychains4`.
However,`programs.proxychains.package = pkgs.proxychains-ng;` only add `/run/current-system/sw/bin/proxychains4`, will not add `/run/current-system/sw/share/zsh/site-functions/_proxychains4`. Is it a bug?
