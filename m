From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] MariaDB: 10.9.4, 10.8.6, 10.6.11, 10.5.18 and 10.4.27
Date: Wed, 09 Nov 2022 22:23:03 +0000
Message-ID: <200197.c1309463204@nixpkgs.nixlore.dev>
In-Reply-To: <200197@nixpkgs.nixlore.dev>
References: <200197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200197#issuecomment-1309463204
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of these are failing to build on macos (10.15 for me):

```
ld: unknown option: --as-needed
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [libmariadb/CMakeFiles/auth_gssapi_client.dir/build.make:129: libmariadb/auth_gssapi_client.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:2718: libmariadb/CMakeFiles/auth_gssapi_client.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
