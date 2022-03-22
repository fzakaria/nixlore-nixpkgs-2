From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alot: fix ModuleNotFoundError of '_notmuch_config'
Date: Tue, 22 Mar 2022 16:56:48 +0000
Message-ID: <165255.c1075391491@nixpkgs.nixlore.dev>
In-Reply-To: <165255@nixpkgs.nixlore.dev>
References: <165255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165255#issuecomment-1075391491
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had had a look at this but couldn't finish the PR. A better fix might be to run the ./configure script in pkgs/development/python-modules/notmuch/default.nix  since that's what creates the file.
