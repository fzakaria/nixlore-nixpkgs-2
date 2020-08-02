From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: allow empty hash
Date: Sun, 02 Aug 2020 19:11:44 +0000
Message-ID: <89885.c667712995@nixpkgs.nixlore.dev>
In-Reply-To: <89885@nixpkgs.nixlore.dev>
References: <89885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89885#issuecomment-667712995
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - no release contains this, but it's okay since you can get the error directly from Nix instead of Nix.

I think you could be hitting a bug though - fetchpypi will probably fail like this with fetchurl/boot.nix. It's been like that since 807413384443b3e65d8f4624b6650695f7c18e78 though.
