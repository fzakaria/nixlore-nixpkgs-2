From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp-socks: 0.6.0 -> 0.7.1
Date: Tue, 28 Dec 2021 18:12:23 +0000
Message-ID: <148599.c1002225182@nixpkgs.nixlore.dev>
In-Reply-To: <148599@nixpkgs.nixlore.dev>
References: <148599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148599#issuecomment-1002225182
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this closed? The commit you mentioned does not go to `master`. Since we already have `python-socks` 2.0, which breaks requirement of `aiohttp-socks` 0.6.0 and cause all downstream packages failed to build, including `electrum`.

Should I reopen it?
