From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-jsonrpc-server: remove ujson version contraint
Date: Sun, 28 Jun 2020 16:26:22 +0000
Message-ID: <91707.c650789249@nixpkgs.nixlore.dev>
In-Reply-To: <91707@nixpkgs.nixlore.dev>
References: <91707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91707#issuecomment-650789249
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mach-nix should probably just pass `--no-dependencies` to `pip`, assuming you fully trust the earlier determined dependencies.

I didn't know about that possibility, thanks. But i don't feel that this is something I'd like to do, since I don't like to trust the dependency resolver blindly. Having this check can reveal problems during build which otherwise would lead to a broken environment without further notice.
I guess `--no-dependencies` isn't used in nixpkgs for the same reason.
