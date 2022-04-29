From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmediainfo{-gui}: 21.09 -> 22.03
Date: Fri, 29 Apr 2022 16:17:23 +0000
Message-ID: <170886.c1113494662@nixpkgs.nixlore.dev>
In-Reply-To: <170886@nixpkgs.nixlore.dev>
References: <170886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170886#issuecomment-1113494662
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to $out/lib/pkgconfig/libmediainfo.pc
```
Libs_Static=${libdir}/libmediainfo.a ${libdir}/libzen.a -lpthread -lz
```
libzen should be `propagatedBuildInputs` for libmediainfo
