From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tile38: 1.29.1 -> 1.30.0
Date: Sun, 13 Nov 2022 06:16:37 +0000
Message-ID: <200973.c1312648943@nixpkgs.nixlore.dev>
In-Reply-To: <200973@nixpkgs.nixlore.dev>
References: <200973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200973#issuecomment-1312648943
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 200973` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- tile38
```sh
error: builder for '/nix/store/7n0iy8hjxy263ws6gslkn8f70mgh3374-tile38-1.29.2-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       >       layeh.com/gopher-json: layeh.com/gopher-json@v0.0.0-20201124131017-552bb3c4c3bf: Get "https://proxy.golang.org/layeh.com/gopher-json/@v/v0.0.0-20201124131017-552bb3c4c3bf.zip": x509: OSStatus -26276
       > github.com/tidwall/tile38/internal/log tested by
       >       github.com/tidwall/tile38/internal/log.test imports
       >    go.uber.org/zap/zapcore: go.uber.org/zap@v1.13.0: Get "https://proxy.golang.org/go.uber.org/zap/@v/v1.13.0.zip": x509: OSStatus -26276
       > github.com/tidwall/tile38/internal/log tested by
       >       github.com/tidwall/tile38/internal/log.test imports
       >    go.uber.org/zap/zaptest/observer: go.uber.org/zap@v1.13.0: Get "https://proxy.golang.org/go.uber.org/zap/@v/v1.13.0.zip": x509: OSStatus -26276
       > github.com/tidwall/tile38/tests tested by
       >     github.com/tidwall/tile38/tests.test imports
       >   github.com/tidwall/pretty: github.com/tidwall/pretty@v1.2.0: Get "https://proxy.golang.org/github.com/tidwall/pretty/@v/v1.2.0.zip": x509: OSStatus -26276
       For full logs, run 'nix log /nix/store/7n0iy8hjxy263ws6gslkn8f70mgh3374-tile38-1.29.2-go-modules.drv'.
```
