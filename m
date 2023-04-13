From: "kamalmarhubi" <kamalmarhubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: 0.4.3 -> 0.5.0
Date: Thu, 13 Apr 2023 00:56:37 +0000
Message-ID: <224566.c1506159896@nixpkgs.nixlore.dev>
In-Reply-To: <224566@nixpkgs.nixlore.dev>
References: <224566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224566#issuecomment-1506159896
X-GitHub-Login: kamalmarhubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on aarch64-darwin. It builds and runs fine:
```
$ nix run github:aaronjheng/nixpkgs/cue#cue -- version
cue version 0.5.0

go version go1.20.3
      -buildmode exe
       -compiler gc
       -trimpath true
     CGO_ENABLED 1
          GOARCH arm64
            GOOS darwin
```
