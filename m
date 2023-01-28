From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport staging-22.11] Pipewire 0.3.65
Date: Sat, 28 Jan 2023 16:33:36 +0000
Message-ID: <212974.c1407434065@nixpkgs.nixlore.dev>
In-Reply-To: <212974@nixpkgs.nixlore.dev>
References: <212974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212974#issuecomment-1407434065
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same test failures on both aarch64-linux and x86_64-linux in libuv.

```
libuv-aarch64-linux> not ok 261 - tcp_bind6_error_addrinuse
libuv-aarch64-linux> # exit code 134
libuv-aarch64-linux> # Output from process `tcp_bind6_error_addrinuse`:
libuv-aarch64-linux> # Assertion failed in test/test-tcp-bind6-error.c on line 60: r == UV_EADDRINUSE
[...]
libuv-aarch64-linux> not ok 267 - tcp_bind_error_addrinuse_listen
libuv-aarch64-linux> # exit code 134
libuv-aarch64-linux> # Output from process `tcp_bind_error_addrinuse_listen`:
libuv-aarch64-linux> # Assertion failed in test/test-tcp-bind-error.c on line 99: r == UV_EADDRINUSE
```
