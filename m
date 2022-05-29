From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tut: 0.0.46 -> 1.0.13
Date: Sun, 29 May 2022 21:51:09 +0000
Message-ID: <171768.c1140531058@nixpkgs.nixlore.dev>
In-Reply-To: <171768@nixpkgs.nixlore.dev>
References: <171768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171768#issuecomment-1140531058
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error:
```
error: builder for '/nix/store/vh7kx4807lw5dbgyh6qiql93gxa87inx-tut-1.0.10.drv' failed with exit code 1;
       last 10 log lines:
       > net/http
       > github.com/gorilla/websocket
       > github.com/RasmusLindroth/go-mastodon
       > github.com/RasmusLindroth/tut/util
       > github.com/RasmusLindroth/tut/auth
       > github.com/RasmusLindroth/tut/api
       > github.com/RasmusLindroth/tut/feed
       > # github.com/RasmusLindroth/tut/feed
       > feed/feed.go:124:28: f.loadingNewer.mux.TryLock undefined (type sync.Mutex has no field or method TryLock)
       > feed/feed.go:142:28: f.loadingOlder.mux.TryLock undefined (type sync.Mutex has no field or method TryLock)
       For full logs, run 'nix log /nix/store/vh7kx4807lw5dbgyh6qiql93gxa87inx-tut-1.0.10.drv'.
```

unsure about how to proceed, it happens with all versions from 1.0.0 to 1.0.10
