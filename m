From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [21.11] backport factorio updates
Date: Sun, 13 Mar 2022 17:41:24 +0000
Message-ID: <163982.c1066148744@nixpkgs.nixlore.dev>
In-Reply-To: <163982@nixpkgs.nixlore.dev>
References: <163982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163982#issuecomment-1066148744
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why "factorio" failed during nixpkgs-rebuild. Might have been network/dns issues. I was able to install it manually:

```
$ factorio --version
Version: 1.1.53 (build 59373, linux64, full)
Binary version: 64
Map input version: 0.18.0-0
Map output version: 1.1.53-0
```

I tested:

- demo and stable versions (client and headless): Game starts.
- experimental versions (client and headless): Game starts, I can connect to the server and play.
