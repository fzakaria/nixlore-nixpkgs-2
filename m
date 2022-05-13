From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Fri, 13 May 2022 18:46:26 +0000
Message-ID: <153329.c1126348402@nixpkgs.nixlore.dev>
In-Reply-To: <153329@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#issuecomment-1126348402
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Heh, does just adding gcc11 work? I wouldn't expect so...

It does:

```
-- The C compiler identification is GNU 11.3.0
```



> I think we want to use gcc11Stdenv instead.

I don't know how because of the special `libsForQt5.mkDerivation`. Just adding `gcc11` to `nativeBuildInputs` was a simple solution and it works.
