From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ocamlfind printconf destdir` is in `/nix/store` after 21.11 update
Date: Sun, 26 Dec 2021 20:48:36 +0000
Message-ID: <152028.c1001240158@nixpkgs.nixlore.dev>
In-Reply-To: <152028@nixpkgs.nixlore.dev>
References: <152028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152028#issuecomment-1001240158
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem was introduced by https://github.com/NixOS/nixpkgs/pull/133008/commits/a3ab43d3a45338f845a0f8a12ed34e84c8b79dae

Fixed in #152276
