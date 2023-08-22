From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Tue, 22 Aug 2023 06:00:27 +0000
Message-ID: <249665.c1687490692@nixpkgs.nixlore.dev>
In-Reply-To: <249665@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#issuecomment-1687490692
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just notice that there's a build issue on `aarch64-darwin`.

I guess it's an extra semicolon.

```
> ../../../../C/AesOpt.c:812:21: fatal error: empty expression statement has no effect; remove unnecessary ';' to silence this warning [-Wextra-semi-stmt]
       >     CTR_START (m, 0);
       >                     ^
       > 1 error generated.
```

Do you think you could update your new patch?
