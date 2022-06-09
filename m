From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jansson: 2.13.1 -> 2.14
Date: Thu, 09 Jun 2022 17:43:27 +0000
Message-ID: <176302.c1151417950@nixpkgs.nixlore.dev>
In-Reply-To: <176302@nixpkgs.nixlore.dev>
References: <176302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176302#issuecomment-1151417950
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it happens because new `jansson` stopped installing shared library:
```
$ find result/
result/
result/include
result/include/jansson.h
result/include/jansson_config.h
result/lib
result/lib/cmake
result/lib/cmake/jansson
result/lib/cmake/jansson/janssonConfig.cmake
result/lib/cmake/jansson/janssonConfigVersion.cmake
result/lib/cmake/jansson/janssonTargets-release.cmake
result/lib/cmake/jansson/janssonTargets.cmake
result/lib/libjansson.a
result/lib/pkgconfig
result/lib/pkgconfig/jansson.pc
```
