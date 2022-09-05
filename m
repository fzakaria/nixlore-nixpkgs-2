From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: init at 1.14.0
Date: Mon, 05 Sep 2022 07:06:02 +0000
Message-ID: <189355.c1236615564@nixpkgs.nixlore.dev>
In-Reply-To: <189355@nixpkgs.nixlore.dev>
References: <189355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189355#issuecomment-1236615564
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That make me think we also need to fix the UTF8 problem, i keep having it.

Isn't setting `LANG` & `LC_TYPE` to `C.UTF-8` enough anymore?
→ https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/elixir/generic-builder.nix#L35-L36
