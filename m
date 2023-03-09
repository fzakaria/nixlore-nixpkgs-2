From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Thu, 09 Mar 2023 15:13:21 +0000
Message-ID: <217476.c1462226339@nixpkgs.nixlore.dev>
In-Reply-To: <217476@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#issuecomment-1462226339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing

```
--- FAIL: TestWaitForCookie (0.59s)
    cookie_test.go:25: assertion failed: error is not nil: timed out waiting for initial fsevents cookie: filewatching failed to start: Start
--- FAIL: TestWaitForCookieAfterClose (0.54s)
    cookie_test.go:46: assertion failed: error is not nil: timed out waiting for initial fsevents cookie: filewatching failed to start: Start
--- FAIL: TestWaitForCookieTimeout (0.56s)
    cookie_test.go:69: assertion failed: error is not nil: timed out waiting for initial fsevents cookie: filewatching failed to start: Start
--- FAIL: TestWaitForCookieWithError (0.73s)
    cookie_test.go:90: assertion failed: error is not nil: timed out waiting for initial fsevents cookie: filewatching failed to start: Start
--- FAIL: TestFileWatching (1.48s)
    filewatcher_test.go:108: assertion failed: error is not nil: timed out waiting for initial fsevents cookie: filewatching failed to start: fw.Start
FAIL
FAIL    github.com/vercel/turbo/cli/internal/filewatcher        4.166s
FAIL
error: builder for '/nix/store/90ajh0xmsi0s4hkqvr7z52facinqhms4-go-turbo-1.8.1.drv' failed with exit code 1;
```
