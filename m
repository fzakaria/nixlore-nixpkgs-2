From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 03:47:57 +0000
Message-ID: <182889.c1223498057@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223498057
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe when you tried you were downloading the `go-modules` derivation from the cache?

Nope, I've been testing this by setting `vendorSha256` to `lib.fakeSha256`.

To clarify: it still throwing the OSError, or something else?
