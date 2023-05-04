From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpio: 2.13 -> 2.14
Date: Thu, 04 May 2023 20:57:10 +0000
Message-ID: <229377.r1413906367@nixpkgs.nixlore.dev>
In-Reply-To: <229377@nixpkgs.nixlore.dev>
References: <229377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229377#pullrequestreview-1413906367
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question for reviewers: is the `cygwin` patch,
>
> ```
>   preConfigure = lib.optionalString stdenv.isCygwin ''
>     sed -i gnu/fpending.h -e 's,include <stdio_ext.h>,,'
>   '';
> ```
>
> still necessary? I don't see a `gnu/fpending.h` file in the tarball.

Are you sure? I'm seeing the file and patched content is present in the file in the tarball.
