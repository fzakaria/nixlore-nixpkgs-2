From: "georgehodgkins" <georgehodgkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang cannot find system headers when run in "-cc1" mode
Date: Wed, 08 Dec 2021 16:11:08 +0000
Message-ID: <148627.c988954037@nixpkgs.nixlore.dev>
In-Reply-To: <148627@nixpkgs.nixlore.dev>
References: <148627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148627#issuecomment-988954037
X-GitHub-Login: georgehodgkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just stopping by while trying to fix this problem on a different project. [This FAQ](https://clang.llvm.org/docs/FAQ.html#i-run-clang-cc1-and-get-weird-errors-about-missing-headers) explains the error; you can get the flags you need to pass to `cc1` for correct compilation by parsing the output of `clang -### -c <your source file>`.
