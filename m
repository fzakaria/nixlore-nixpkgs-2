From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix cflags for finding C++ headers
Date: Wed, 29 Jul 2020 09:21:30 +0000
Message-ID: <94160.c665547333@nixpkgs.nixlore.dev>
In-Reply-To: <94160@nixpkgs.nixlore.dev>
References: <94160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94160#issuecomment-665547333
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, but I had checked that it is using clang from nixpkgs in some way, too.  EDIT: in particular
```bash
    # However, we want to use the wrapped compiler whenever possible.
    export CC="${clang}/bin/clang"
```
