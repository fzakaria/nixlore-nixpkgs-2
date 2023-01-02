From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lief` python package cannot be imported
Date: Mon, 02 Jan 2023 17:36:45 +0000
Message-ID: <208779.c1369112872@nixpkgs.nixlore.dev>
In-Reply-To: <208779@nixpkgs.nixlore.dev>
References: <208779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208779#issuecomment-1369112872
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks like this might be a common theme among all packages created via `toPythonModule`: `lirc`, `mercurial` and `nftables` (randomly sampled) don't appear to be importable either.
