From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Sun, 01 Oct 2023 14:24:32 +0000
Message-ID: <257452.c1742098029@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742098029
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, yes, that works, but then another pops up which I'd be hesitant to just exclude:
```
-------------------------------------------------------------------------------
Test closing database during long running query
-------------------------------------------------------------------------------
/tmp/nix-build-duckdb-0.9.0.drv-3/source/test/api/test_api.cpp:68
...............................................................................

/tmp/nix-build-duckdb-0.9.0.drv-3/source/test/api/test_api.cpp:85: FAILED:
  REQUIRE( correct )
with expansion:
  false
```
