From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nodejs fix darwin build
Date: Tue, 24 Aug 2021 13:23:52 +0000
Message-ID: <132543.c904639302@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543#issuecomment-904639302
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has been fixed in another PR.

@happysalada I'm running into this issue when trying to build a custom node version (16.7.0). What is the other PR which fixes this?

Edit: I see now we have a patch to exclude instrumentation, so I assume that is what fixed it.
