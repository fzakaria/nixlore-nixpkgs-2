From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeimage: unstable-2020-07-04 -> unstable-2021-11-01
Date: Tue, 21 Dec 2021 16:04:33 +0000
Message-ID: <151592.c998902612@nixpkgs.nixlore.dev>
In-Reply-To: <151592@nixpkgs.nixlore.dev>
References: <151592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151592#issuecomment-998902612
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: It's fixed.

`imv` fails to build unfortunately:
```
/nix/store/5rs0jfwgffx4cizpsn7ffhhisl22bxh0-binutils-2.35.2/bin/ld: /nix/store/bg1hvjpii0946f75hwhavymn7pwz52k9-freeimage-unstable-2021-11-01/lib/libfreeimage.so: undefined reference to `FreeImage_ZLibCRC32'
collect2: error: ld returned 1 exit status
```
Wonder why.

EDIT: I think my new patch is borked. I think I accidentally removed this file from the library.
