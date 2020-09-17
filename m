From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Thu, 17 Sep 2020 19:07:24 +0000
Message-ID: <97444.c694439419@nixpkgs.nixlore.dev>
In-Reply-To: <97444@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#issuecomment-694439419
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refactored the node packages part to use generated standalone `node-packages.nix` to avoid touching global `nodePackages`.

@midchildan Have a look? What do you think about it?
