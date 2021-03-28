From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kiwix: fix and update
Date: Sun, 28 Mar 2021 19:40:41 +0000
Message-ID: <117851.c808948495@nixpkgs.nixlore.dev>
In-Reply-To: <117851@nixpkgs.nixlore.dev>
References: <117851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117851#issuecomment-808948495
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64 linux:

```
builder for '/nix/store/pcnpl5pgcyzvq3k73m5ri6n2c594s73q-zimreader-0.92.drv' failed with exit code 2; last 10 log lines:
        |                      ^~~~
  main.cpp:84:20: error: 'class zim::File' has no member named 'good'
     84 |     if (!indexFile.good())
        |                    ^~~~
  make[2]: *** [Makefile:501: main.o] Error 1
  rm browsescreen.cpp zimcomp.cpp wikibits_js.cpp Wiki_png.cpp notfound.cpp linuxtag2009.cpp article.cpp redirect.cpp user_css.cpp search.cpp skin.cpp index.cpp number.cpp pager.cpp GFDL.cpp random.cpp searchresults.cpp main_css.cpp tntnet_png.cpp openzim_css.cpp browseresults.cpp browse.cpp openzim_skin.cpp monobookde_css.cpp ajax_js.cpp zimwp_css.cpp headbg_jpg.cpp monobook_skin.cpp searcharticles.cpp common_css.cpp commonPrint_css.cpp
  make[2]: Leaving directory '/build/source/zimreader/src'
  make[1]: *** [Makefile:348: all] Error 2
  make[1]: Leaving directory '/build/source/zimreader/src'
  make: *** [Makefile:449: all-recursive] Error 1
```

edit - wait - this is a pre-existing failure. ignore.
