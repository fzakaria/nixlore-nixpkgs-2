From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: surrealdb
Date: Thu, 19 Oct 2023 20:21:17 +0000
Message-ID: <257539.c1771650513@nixpkgs.nixlore.dev>
In-Reply-To: <257539@nixpkgs.nixlore.dev>
References: <257539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257539#issuecomment-1771650513
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build works by now, but there's a test failure:

```
test ws_integration::live_live_endpoint ... FAILED
test ws_integration::variable_auth_live_query ... ok

failures:

---- ws_integration::live_live_endpoint stdout ----
thread 'ws_integration::live_live_endpoint' panicked at 'Error waiting for messages: Some("Expected 2 messages but got 1 after 500ms: [Object {\"result\": Array [Object {\"result\": Array [Object {\"id\": String(\"table_FD40A9A361884C56B5908A934164884A:⟨an-id-goes-here⟩\"), \"name\": String(\"ok\")}], \"status\": String(\"OK\"), \"time\": String(\"57.541µs\")}], \"id\": String(\"1\")}]")', tests/ws_integration.rs:617:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
