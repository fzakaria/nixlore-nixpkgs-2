From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Wed, 05 Apr 2023 11:35:20 +0000
Message-ID: <221229.c1497338659@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1497338659
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ maintainers/scripts/convert-to-import-cargo-lock.sh anki
converting anki (1/1)
thread 'main' panicked at 'package should contain cargoHash/cargoSha256', src/main.rs:176:52
```

The automated tool couldn't get all of it, but it was easy enough to do the rest by hand.

Updated, verified it builds and launches after converting it from `fetchCargoTarball` to `importCargoLock`
