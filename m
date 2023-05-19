From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .narinfo is corrupt, cannot install software and cannot update after gc
Date: Fri, 19 May 2023 19:04:40 +0000
Message-ID: <232802.c1555108287@nixpkgs.nixlore.dev>
In-Reply-To: <232802@nixpkgs.nixlore.dev>
References: <232802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232802#issuecomment-1555108287
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use custom binary cache? If yes and you happen to use `nix-serve`, try upgrading to the version from master, which [might fix the problem](https://github.com/edolstra/nix-serve/pull/48).

If you are able to upgrade nix to the (not yet released) master version, you will get [more detailed information about what's the problem](https://github.com/NixOS/nix/pull/8233).

If the above is not applicable, disable custom binary caches (`substituters`) in your `nix.conf`.
