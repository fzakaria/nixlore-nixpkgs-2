From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of `cc.gcc`
Date: Mon, 07 Sep 2020 18:54:59 +0000
Message-ID: <91293.c688474676@nixpkgs.nixlore.dev>
In-Reply-To: <91293@nixpkgs.nixlore.dev>
References: <91293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91293#issuecomment-688474676
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because it's trying to use nix-built gcc via `gccForLibs`. Will post fix in a moment. Thanks!!
