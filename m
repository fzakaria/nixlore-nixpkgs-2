From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kernel: Added optional support for consoleLogLevel
Date: Mon, 31 Jul 2023 13:29:13 +0000
Message-ID: <246342.c1658375240@nixpkgs.nixlore.dev>
In-Reply-To: <246342@nixpkgs.nixlore.dev>
References: <246342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246342#issuecomment-1658375240
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but use lib.optional over lib.optionals here

For the record, the use of `lib.optional` are regarded by some as [potentially harmful](https://discourse.nixos.org/t/lib-optional-considered-harmful/7081). While there aren't any guidelines recommending against using it, I don't think it should be enforced either.
