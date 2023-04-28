From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gnugrep_3.7_=E2=86=92_3.10?=
Date: Fri, 28 Apr 2023 06:23:22 +0000
Message-ID: <228535.c1527051786@nixpkgs.nixlore.dev>
In-Reply-To: <228535@nixpkgs.nixlore.dev>
References: <228535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228535#issuecomment-1527051786
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the (minor) challenge of the new version if a new `pcre2` dependency in `gzip` (instead of old `pcre`). Will need a minor but careful careful tweaking of `bootstrapTools` to package the library safely:

```
* Noteworthy changes in release 3.8 (2022-09-02) [stable]

** Changes in behavior

  The -P option is now based on PCRE2 instead of the older PCRE,
  thanks to code contributed by Carlo Arenas.
```
