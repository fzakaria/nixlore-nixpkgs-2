From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: consistent pandoc version
Date: Thu, 14 Apr 2022 12:59:25 +0000
Message-ID: <168598.c1099160066@nixpkgs.nixlore.dev>
In-Reply-To: <168598@nixpkgs.nixlore.dev>
References: <168598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168598#issuecomment-1099160066
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no real suggestion tbh. Something that would be nice (but I don't know if there would be any other consumers) could be to define something like `lib.versions.currentStable` (?) and use that for this pin and other pins.

Would it be possible to use that in a nix-shell shebang?  I'd be surprised, but don't feel confident enough to categorically say it wouldn't be…
