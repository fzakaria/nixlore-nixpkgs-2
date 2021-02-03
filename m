From: "lechner" <lechner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.5.0 -> 4.6.0
Date: Wed, 03 Feb 2021 18:28:18 +0000
Message-ID: <111687.c772723341@nixpkgs.nixlore.dev>
In-Reply-To: <111687@nixpkgs.nixlore.dev>
References: <111687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111687#issuecomment-772723341
X-GitHub-Login: lechner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the shared library, too, `strings libwolfssl.so.24.3.0` shows
```
-ffile-prefix-map=/build/wolfssl-xS0k1d/wolfssl-4.6.0=.
```
It is somewhat ironic that this option, which is designed to assist with with reproducible builds, actually prevents them because the build option is listed in the output binaries.

I will address it with upstream in the near future.
