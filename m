From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.0.6 -> 1.1.1
Date: Sun, 29 Nov 2020 17:07:35 +0000
Message-ID: <105312.c735425214@nixpkgs.nixlore.dev>
In-Reply-To: <105312@nixpkgs.nixlore.dev>
References: <105312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105312#issuecomment-735425214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105312` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- brise
- fcitx-engines.rime
- librime

  2 packages built:

- goldendict
- opencc

librime
```
/build/source/src/rime/gear/simplifier.cc: In member function 'bool rime::Opencc::ConvertWord(const string&, std::vector<std::__cxx11::basic_string<char> >*)':
/build/source/src/rime/gear/simplifier.cc:57:46: error: cannot convert 'std::__cxx11::basic_string<char>' to 'const char*' in initialization
   57 |       for (const char* value : entry->Values()) {
      |                                              ^
make[2]: *** [src/CMakeFiles/rime.dir/build.make:1213: src/CMakeFiles/rime.dir/rime/gear/simplifier.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:212: src/CMakeFiles/rime.dir/all] Error 2
make: *** [Makefile:160: all] Error 2
```
