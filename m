From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaposix fails to build: required symbol 'socket' not found in any of libc, libsocket
Date: Wed, 16 Sep 2020 07:48:16 +0000
Message-ID: <97535.c693236735@nixpkgs.nixlore.dev>
In-Reply-To: <97535@nixpkgs.nixlore.dev>
References: <97535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97535#issuecomment-693236735
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thx @vcunat , build works fine on `staging-20.09` and `staging-next` where revert is also done.

When #97385 is merged luaposix should be fine again.
