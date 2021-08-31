From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaformatter: fix darwin build
Date: Tue, 31 Aug 2021 15:01:59 +0000
Message-ID: <136297.c909320322@nixpkgs.nixlore.dev>
In-Reply-To: <136297@nixpkgs.nixlore.dev>
References: <136297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136297#issuecomment-909320322
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to `gccStdenv` (as a fix for MacOS) doesn't work after https://github.com/NixOS/nixpkgs/pull/134716. I guess one solution would be to revert it and merge this PR in order to support both platforms.
