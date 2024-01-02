From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: surrealdb
Date: Tue, 02 Jan 2024 13:10:57 +0000
Message-ID: <257539.c1874008557@nixpkgs.nixlore.dev>
In-Reply-To: <257539@nixpkgs.nixlore.dev>
References: <257539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257539#issuecomment-1874008557
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter a different test failure, but also on related to websockets:

```
running 25 tests
test ws_integration::create ... ok
test ws_integration::authenticate ... ok
test ws_integration::format_json ... ok
test ws_integration::delete ... ok
test ws_integration::format_pack ... ok
test ws_integration::insert ... ok
test ws_integration::format_cbor ... ok
test ws_integration::info ... ok
test ws_integration::let_and_set ... ok
test ws_integration::invalidate ... ok
test ws_integration::kill_query_endpoint ... ok
test ws_integration::merge ... ok
test ws_integration::kill_kill_endpoint ... ok
test ws_integration::live_query_endpoint ... ok
test ws_integration::live_live_endpoint ... ok
test ws_integration::signin ... FAILED
test ws_integration::patch ... ok
test ws_integration::ping ... ok
test ws_integration::query ... ok
test ws_integration::select ... ok
test ws_integration::unset ... ok
test ws_integration::signup ... ok
test ws_integration::update ... ok
test ws_integration::version ... ok
test ws_integration::variable_auth_live_query ... ok
   Vendoring foundationdb-gen v0.8.0 (/build/source/cargo-home.L1d/registry/src/index.crate
failures:
-gen
---- ws_integration::signin stdout ----
thread 'ws_integration::signin' panicked at tests/ws_integration.rs:171:9:
result: Err(Protocol(ResetWithoutClosingHandshake))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
s.io-6f17d22bba15001f/foundationdb-sys-0.8.0) to surrealdb-1.0.0-vendor.tar.gz/foundationdb
-sys
failures:
    ws_integration::signin
```
