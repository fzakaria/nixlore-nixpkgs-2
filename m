From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: 1.14.3 -> 1.14.4
Date: Thu, 04 Jun 2020 04:37:16 +0000
Message-ID: <89334.c638597422@nixpkgs.nixlore.dev>
In-Reply-To: <89334@nixpkgs.nixlore.dev>
References: <89334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89334#issuecomment-638597422
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure message is
```
--- FAIL: TestDontCacheBrokenHTTP2Conn (0.05s)
    transport_test.go:6079: for iteration 5, doBreak=false; unexpected error Get "https://127.0.0.1:40267": some write error
    transport_test.go:6083: GotConn calls = 0; want 1
```
