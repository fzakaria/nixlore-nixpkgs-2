From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: old/new swapped in `nix-build --check`?
Date: Fri, 26 Jun 2020 07:06:24 +0000
Message-ID: <91531.c650015350@nixpkgs.nixlore.dev>
In-Reply-To: <91531@nixpkgs.nixlore.dev>
References: <91531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91531#issuecomment-650015350
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand it, the current message is alright -  all packages in `/nix/store` depend primarily on other packages from `/nix/store` too, without relying on global state like `/usr/bin/env` or `/lib`.

That is: the original, source file had `/usr/bin/env python` and the new, Nix-built file has `/nix/store/fancy-hash/bin/python` - so the message seems fine; why do you think it should be the other way around? :-)
