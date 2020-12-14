From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP: Added SSH2 and msgpack extensions.
Date: Mon, 14 Dec 2020 07:28:00 +0000
Message-ID: <106867.c744233957@nixpkgs.nixlore.dev>
In-Reply-To: <106867@nixpkgs.nixlore.dev>
References: <106867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106867#issuecomment-744233957
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some local builds.

The following builds on x86_64-linux:
- php73Extensions.ssh2
- php73Extensions.msgpack
- php74Extensions.ssh2
- php74Extensions.msgpack
- php80Extensions.msgpack

The following doesn't build on x86_64-linux:
- php80Extensions.ssh2

Maybe there's some newer version or patch that make it work with PHP 8.0? If not it should be marked as broken on PHP 8.0.
