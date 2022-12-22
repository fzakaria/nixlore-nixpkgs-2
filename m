From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .
Date: Thu, 22 Dec 2022 14:59:44 +0000
Message-ID: <206469.c1362940248@nixpkgs.nixlore.dev>
In-Reply-To: <206469@nixpkgs.nixlore.dev>
References: <206469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206469#issuecomment-1362940248
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be desirable to keep this as an open issue until the fonts can also be used when installed imperatively with `nix-env -iA`? I realise I unfortunately have not specified this installation method in the title.

Good question. IMHO it is indeed not obvious that fonts installed imperativly don't get included.
OTOH `nix-env` has quite a few quirks.

Maybe we should add a caveat to the wiki page..
