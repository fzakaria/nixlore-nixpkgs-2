From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: install static libraries to dev
Date: Sat, 20 Jun 2020 16:14:16 +0000
Message-ID: <90218.c647015111@nixpkgs.nixlore.dev>
In-Reply-To: <90218@nixpkgs.nixlore.dev>
References: <90218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90218#issuecomment-647015111
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we don't want to build static libraries we should be setting ZSTD_BUILD_STATIC to OFF instead.

See the code comment:
```
# They require STATIC for bin/zstd and tests.
```

I didn't investigate why... it seemed a little weird that the binary can't be linked against the dynamic library.
