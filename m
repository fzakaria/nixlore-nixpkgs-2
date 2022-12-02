From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix cross-compilation on riscv
Date: Fri, 02 Dec 2022 16:02:38 +0000
Message-ID: <204118.c1335471001@nixpkgs.nixlore.dev>
In-Reply-To: <204118@nixpkgs.nixlore.dev>
References: <204118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204118#issuecomment-1335471001
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should only affect cross compilation to the best of my knowledge, and correctly setting `CMAKE_SYSTEM_PROCESSOR` may fix the issue without the hack, see https://cmake.org/cmake/help/latest/variable/CMAKE_SYSTEM_PROCESSOR.html and https://bitbucket.org/multicoreware/x265_git/src/4da1198a94028026ce96ba1781d3c7842e74e173/source/CMakeLists.txt#lines-44
