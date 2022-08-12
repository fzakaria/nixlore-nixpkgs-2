From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Fri, 12 Aug 2022 19:38:55 +0000
Message-ID: <178258.c1213454115@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1213454115
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately my knowledge about the Linux-Arm64 toolchain is null to void, teh same can be said about Darwin.

The Arm64 Linux says that a mysterious header is missing. Sometimes it happens because of outdated C++ compilers. 

Reading the https://en.cppreference.com/w/cpp/compiler_support, it looks like GCC 10, Clang 7 and  Apple Clang 10 have some suppiort to std::span.

The x64-darwin looks like a problem with Boost libraries. Maybe another cryptic compiler problem.

I would Mcgyver a bit and test each GCC and Clang version from the newest to oldest in order to find anything.
