From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 0.4.0 -> 0.9.0
Date: Tue, 29 Dec 2020 18:43:31 +0000
Message-ID: <106403.c752200263@nixpkgs.nixlore.dev>
In-Reply-To: <106403@nixpkgs.nixlore.dev>
References: <106403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106403#issuecomment-752200263
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar done, thank you -- I hadn't been aware of `buildGoModule`.

That said, with the cutover, the tests are no longer able to succeed -- it looks like the data they need at runtime (stored in the `testdata` and `cmd/desync/testdata` subdirectories of the desync source tree) is unavailable. I don't see any hints in the `buildGoModule` documentation on how to address that; would you have guidance?
