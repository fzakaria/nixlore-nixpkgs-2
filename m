From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofer: init at 2.30b
Date: Mon, 12 Oct 2020 02:47:54 +0000
Message-ID: <100171.c706824714@nixpkgs.nixlore.dev>
In-Reply-To: <100171@nixpkgs.nixlore.dev>
References: <100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100171#issuecomment-706824714
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `goferc` doesn't work since it's a shell script has hardcoded paths.

```
$ ./result/bin/goferc hello.hs 
./result/bin/goferc: line 34: /usr/local/lib/Gofer/gofc: No such file or directory
[Compiling with gcc]
clang: error: no such file or directory: './hello.c'
clang: error: no such file or directory: '/usr/local/lib/Gofer/runtime.o'
error: /Applications/Xcode.app/Contents/Developer/Toolchains/
```
