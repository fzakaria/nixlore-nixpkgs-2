From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mkdocs-minify: 0.6.3 -> 0.7.1
Date: Mon, 23 Oct 2023 18:16:58 +0000
Message-ID: <251931.c1775758372@nixpkgs.nixlore.dev>
In-Reply-To: <251931@nixpkgs.nixlore.dev>
References: <251931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251931#issuecomment-1775758372
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requirements specify htmlmin2 and we are passing htmlmin.
even when disabling those tests, the package build still fails.
I tried packaging htmlmin2, the fork of htmlmin, but I still get those tests failures and the build fail on darwin.
I'm curious if you have a better way to resolve this.
