From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: drop ncurses dep
Date: Wed, 04 May 2022 06:58:04 +0000
Message-ID: <171499.c1116986371@nixpkgs.nixlore.dev>
In-Reply-To: <171499@nixpkgs.nixlore.dev>
References: <171499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171499#issuecomment-1116986371
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build purescript purescript.passthru.tests.minimal-module

Let's see if the tests build on darwin.  _edit_: Yup, they did build.  I imagine this PR is good to go for darwin as well.
