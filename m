From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Fri, 22 Jan 2021 00:30:49 +0000
Message-ID: <110375.c765030083@nixpkgs.nixlore.dev>
In-Reply-To: <110375@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#issuecomment-765030083
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm it looks like there is an iconv error:
```
  cargo:warning=In file included from libgit2/src/commit_list.c:12:
  cargo:warning=In file included from libgit2/src/odb.h:19:
  cargo:warning=In file included from libgit2/src/filter.h:12:
  cargo:warning=In file included from libgit2/src/attr_file.h:17:
  cargo:warning=In file included from libgit2/src/futils.h:14:
  cargo:warning=libgit2/src/path.h:430:10: fatal error: 'iconv.h' file not found
  cargo:warning=#include <iconv.h>
  cargo:warning=         ^~~~~~~~~
  cargo:warning=In file included from libgit2/src/merge_driver.c:12:
  cargo:warning=In file included from libgit2/src/merge.h:15:
  cargo:warning=In file included from libgit2/src/iterator.h:15:
  cargo:warning=In file included from libgit2/src/ignore.h:12:
  cargo:warning=In file included from libgit2/src/repository.h:24:
  cargo:warning=In file included from libgit2/src/attrcache.h:12:
  cargo:warning=In file included from libgit2/src/attr_file.h:17:
  cargo:warning=In file included from libgit2/src/futils.h:14:
  cargo:warning=libgit2/src/path.h:430:10: fatal error: 'iconv.h' file not found
  cargo:warning=#include <iconv.h>
  cargo:warning=         ^~~~~~~~~
  cargo:warning=1 error generated.
  exit code: 1
  ```
