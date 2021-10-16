From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: Fix build configuration for riscv64-linux
Date: Sat, 16 Oct 2021 00:10:26 +0000
Message-ID: <141817.r781306210@nixpkgs.nixlore.dev>
In-Reply-To: <141817@nixpkgs.nixlore.dev>
References: <141817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141817#pullrequestreview-781306210
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, built pkgsCross.riscv64.openssl

Before:

```
Configuring OpenSSL version 1.1.1l (0x101010cfL) for linux-generic64
```

After:

```
Configuring OpenSSL version 1.1.1l (0x101010cfL) for linux64-riscv64
```

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
