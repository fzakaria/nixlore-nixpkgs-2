From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gimp-with-plugins build is broken by "ufraw" in master
Date: Wed, 16 Sep 2020 14:53:43 +0000
Message-ID: <98103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98103
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ufraw-unstable-2019-06-12` in b585d600821be50f7e8a16ae84e2b8ec4d73d6e8 does no longer compile, which is a problem because the package is a dependency of `gimp-with-plugins`. According to `git bisect`, the commit that broke the build is b181edb32282f1fd0d0359f60d81e8dca9f91c21:

~~~
commit b181edb32282f1fd0d0359f60d81e8dca9f91c21
Author: Mica Semrick <mica@silentumbrella.com>
Date:   Sat Aug 29 19:37:25 2020 -0700

    exiv2: 0.27.2 -> 0.27.3
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98103
