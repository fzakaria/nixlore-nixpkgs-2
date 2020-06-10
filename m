From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Wed, 10 Jun 2020 01:51:42 +0000
Message-ID: <89084.c641671929@nixpkgs.nixlore.dev>
In-Reply-To: <89084@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#issuecomment-641671929
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laserbat Thanks. I still can't get it to build though, sorry.

When I run the commands in that script and then build, I get:
```
CMake Error at CMakeLists.txt:12 (add_subdirectory):
  add_subdirectory given source "include/vstsdk" which is not an existing
  directory.


CMake Error at CMakeLists.txt:13 (add_airwindows_plugin):
  Unknown CMake command "add_airwindows_plugin".


-- Configuring incomplete, errors occurred!
```

When I change the commands to use "include/vstsdk" instead, I get:
```
CMake Error at CMakeLists.txt:12 (add_subdirectory):
  The source directory

    /tmp/nix-build-airwindows-unstable-2020-06-05.drv-0/source/plugins/LinuxVST/include/vstsdk

  does not contain a CMakeLists.txt file.


CMake Error at CMakeLists.txt:13 (add_airwindows_plugin):
  Unknown CMake command "add_airwindows_plugin".


-- Configuring incomplete, errors occurred!
```
