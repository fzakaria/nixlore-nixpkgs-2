From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-jsonrpc-server: remove ujson version contraint
Date: Sun, 28 Jun 2020 13:56:29 +0000
Message-ID: <91707.c650763390@nixpkgs.nixlore.dev>
In-Reply-To: <91707@nixpkgs.nixlore.dev>
References: <91707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91707#issuecomment-650763390
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mach-nix should probably just pass `--no-dependencies` to `pip`, assuming you fully trust the earlier determined dependencies.
