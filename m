From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isCross convenience attr
Date: Thu, 27 Jan 2022 00:08:37 +0000
Message-ID: <156908.c1022718376@nixpkgs.nixlore.dev>
In-Reply-To: <156908@nixpkgs.nixlore.dev>
References: <156908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156908#issuecomment-1022718376
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do

```
stdenv.buildPlatform != stdenv.hostPlatform
```

all over Nipxkgs, not what you wrote. host != target is much more niche and only for compilers.

I've resisted adding this, because I think it's important that people know what the platforms mean, and `isCross` allows people to not know.
