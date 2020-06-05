From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Fri, 05 Jun 2020 19:44:27 +0000
Message-ID: <89084.c639753714@nixpkgs.nixlore.dev>
In-Reply-To: <89084@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#issuecomment-639753714
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laserbat 
When I try to build that tree, I get:
```
-- Configuring done
CMake Error at CMakeLists.txt:19 (add_library):
  Cannot find source file:

    /tmp/nix-build-airwindows-2020-06-05.drv-0/source/plugins/LinuxVST/vstsdk/vstplugmain.cpp

  Tried extensions .c .C .c++ .cc .cpp .cxx .cu .m .M .mm .h .hh .h++ .hm
  .hpp .hxx .in .txx


CMake Error at CMakeLists.txt:26 (add_library):
  No SOURCES given to target: uLawEncode


CMake Error at CMakeLists.txt:26 (add_library):
  No SOURCES given to target: uLawDecode


CMake Error at CMakeLists.txt:26 (add_library):
  No SOURCES given to target: DeRez


CMake Error at CMakeLists.txt:26 (add_library):
  No SOURCES given to target: Golem
```
And then a whole lot more similar lines.
Any idea?
