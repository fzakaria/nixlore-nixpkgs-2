From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Sun, 25 Sep 2022 21:15:15 +0000
Message-ID: <189674.c1257281314@nixpkgs.nixlore.dev>
In-Reply-To: <189674@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#issuecomment-1257281314
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream Makefile allows overriding CC, I believe:

https://github.com/lh3/seqtk/blob/b98236dde9d46ebad574652cc4e1bf8270b330be/Makefile#L1

Maybe `makeFlags = [ "CC=cc" ];` should work.
