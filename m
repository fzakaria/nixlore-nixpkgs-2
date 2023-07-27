From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use stdenv libc++ on Darwin
Date: Thu, 27 Jul 2023 20:35:19 +0000
Message-ID: <245641.c1654532389@nixpkgs.nixlore.dev>
In-Reply-To: <245641@nixpkgs.nixlore.dev>
References: <245641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245641#issuecomment-1654532389
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Anki is failing to build because it depends on qtwebengine6, which is broken right now but will be fixed by #245640.
* Hydrus build seems to be non-deterministic. It sometimes succeeds and sometimes fails for me. 🤷🏻‍♂️
* Mnemosyne depends on Anki and fails due to the Anki failure.
* I don’t know why swiftPackages.swift-unwrapped is showing as failed on aarch64-darwin but the individual outputs show as succeeded.
