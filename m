From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: add database.* options
Date: Sun, 02 Jan 2022 20:46:06 +0000
Message-ID: <108906.c1003772657@nixpkgs.nixlore.dev>
In-Reply-To: <108906@nixpkgs.nixlore.dev>
References: <108906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108906#issuecomment-1003772657
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse oh I was going to test fully removing passwords: https://github.com/symphorien/nixpkgs/commit/861ca32393a1682a1ac40c4f4fe34abde204ccd8

Honestly the miniflux service is sooo simple that if you don't want a local database you are better off rewriting everything from scratch, so I'd favor simplicity with no options.

I think I'll still open a PR when I test it for real (the nixos tests works) to drive discussion.
