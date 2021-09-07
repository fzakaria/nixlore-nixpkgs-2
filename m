From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa doesn't cross-compile anymore
Date: Tue, 07 Sep 2021 16:39:29 +0000
Message-ID: <136926.c914458775@nixpkgs.nixlore.dev>
In-Reply-To: <136926@nixpkgs.nixlore.dev>
References: <136926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136926#issuecomment-914458775
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, meson log doesn't seem very helpful:
```
WARNING: Ignoring LLVM CMake dependency because dynamic was requested
llvm-config binary missing from cross or native file, or env var undefined.
Default target is not allowed for cross use
llvm-config found: NO need '>= 3.9.0'
```
