From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and qtwebengine based browsers have broken text rendering (invisible)
Date: Thu, 22 Jul 2021 12:52:24 +0000
Message-ID: <131074.c884887376@nixpkgs.nixlore.dev>
In-Reply-To: <131074@nixpkgs.nixlore.dev>
References: <131074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131074#issuecomment-884887376
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolling back to chromium v91.0.4472.114 fixes the problem:

```
nix run -f https://github.com/NixOS/nixpkgs/archive/aaaa05c78e3ad679335acedafda0a10c62798183.tar.gz chromium -c chromium
```
