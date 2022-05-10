From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Tue, 10 May 2022 06:31:10 +0000
Message-ID: <153329.r967236462@nixpkgs.nixlore.dev>
In-Reply-To: <153329@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#pullrequestreview-967236462
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, if I find some time I might try building and running this on my pinephone.

qcoro is broken, that's a shame...

Build failure in audiotube:
```
audiotube> /build/audiotube-22.04/build/src/audiotube_autogen/EWIEGA46WW/../../../../src/multiiterableview.h:9:10: fatal error: span: No such file or directory
audiotube>     9 | #include <span>
audiotube>       |          ^~~~~~
audiotube> compilation terminated.
audiotube> make[2]: *** [src/CMakeFiles/audiotube.dir/build.make:89: src/CMakeFiles/audiotube.dir/audiotube_autogen/mocs_compilation.cpp.o] Error 1
```
Angelfish build is also broken

Will try to build everything tonight, hopefully can report back tomorrow or the day after. (No need to hold up merging)

Aww, OOM killer killed the build, retrying...
