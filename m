From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasilibc: unstable-2021-09-23 -> unstable-2022-04-12
Date: Thu, 14 Apr 2022 17:07:55 +0000
Message-ID: <168516.c1099419739@nixpkgs.nixlore.dev>
In-Reply-To: <168516@nixpkgs.nixlore.dev>
References: <168516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168516#issuecomment-1099419739
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I head a very silly typo
```diff
-      "SYSROOT_INCL=$SYSROOT_INC"
+      "SYSROOT_INC:=$SYSROOT_INC"
```
