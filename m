From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: build with openssl
Date: Fri, 10 Jun 2022 18:04:50 +0000
Message-ID: <175105.c1152609500@nixpkgs.nixlore.dev>
In-Reply-To: <175105@nixpkgs.nixlore.dev>
References: <175105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175105#issuecomment-1152609500
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens without pkg-config?

It fails to build with the following message:

```
# pkg-config --cflags  -- libssl libcrypto
pkg-config: exec: "pkg-config": executable file not found in $PATH
```
