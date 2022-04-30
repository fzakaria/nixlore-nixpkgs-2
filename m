From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucenepp: install header files of lucene-contrib
Date: Sat, 30 Apr 2022 10:17:09 +0000
Message-ID: <171009.c1113963366@nixpkgs.nixlore.dev>
In-Reply-To: <171009@nixpkgs.nixlore.dev>
References: <171009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171009#issuecomment-1113963366
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some packages use `LuceneContrib.h` ，which is not available in NixOS‘s lucenepp

According to `result/lib/pkgconfig/liblucene++-contrib.pc`
```
includedir=${prefix}/include/lucene++
lib=lucene++-contrib
```
header files of lucene-contrib should move to `$out/include/lucene++`


https://packages.debian.org/bookworm/amd64/liblucene++-dev/filelist  can also confirm this
