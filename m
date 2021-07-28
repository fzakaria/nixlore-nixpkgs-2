From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Wed, 28 Jul 2021 21:12:15 +0000
Message-ID: <131741.c888624721@nixpkgs.nixlore.dev>
In-Reply-To: <131741@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#issuecomment-888624721
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Fails to build on macos 10.15:

```
-- Looking for pthread.h
-- Looking for pthread.h - not found
CMake Error at /nix/store/vl9s7y2945kkb765r4hyznzss0yxy1wr-cmake-3.19.7/share/cmake-3.19/Modules/FindPackageHandleStandardArgs.cmake:218 (message):
  Could NOT find Threads (missing: Threads_FOUND)
Call Stack (most recent call first):
  /nix/store/vl9s7y2945kkb765r4hyznzss0yxy1wr-cmake-3.19.7/share/cmake-3.19/Modules/FindPackageHandleStandardArgs.cmake:582 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/vl9s7y2945kkb765r4hyznzss0yxy1wr-cmake-3.19.7/share/cmake-3.19/Modules/FindThreads.cmake:234 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:107 (find_package)


-- Configuring incomplete, errors occurred!
```
