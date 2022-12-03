From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 03 Dec 2022 10:00:26 +0000
Message-ID: <201859.c1336126254@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1336126254
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone explain why `sqlitecpp` is supposed to be affected by this change? I tested whether I can build it with this patch and it wasn't affected:

```
curl -L https://github.com/NixOS/nixpkgs/pull/201859.patch | git apply && nix build --show-trace -Lf. sqlitecpp`
```
