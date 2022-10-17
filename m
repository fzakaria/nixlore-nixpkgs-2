From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.12 -> 1.2.13
Date: Mon, 17 Oct 2022 05:53:36 +0000
Message-ID: <196167.c1280324845@nixpkgs.nixlore.dev>
In-Reply-To: <196167@nixpkgs.nixlore.dev>
References: <196167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196167#issuecomment-1280324845
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks OK to me
```
$ nix-prefetch-url https://www.zlib.net/fossils/zlib-1.2.13.tar.gz |  xargs nix hash to-sri --type sha256
path is '/nix/store/3yhi12pgsmv2dz0x2ialvjw51lnv4jw8-zlib-1.2.13.tar.gz'
sha256-s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=
```

However, on sourceforge I see only versions up to 1.2.11: https://sourceforge.net/projects/libpng/files/zlib/
