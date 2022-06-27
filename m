From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Mon, 27 Jun 2022 11:36:05 +0000
Message-ID: <178258.c1167242875@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1167242875
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres 
On Linux, is there any way to use [`FetchContent`](https://cmake.org/cmake/help/latest/module/FetchContent.html) (internally executing `git clone`) of CMake?

```console
    [ 22%] Performing download step (git clone) for 'ut-populate'
    Cloning into 'ut-src'...
    fatal: unable to access 'https://github.com/boost-ext/ut/': Could not resolve host: github.com
    Cloning into 'ut-src'...
    fatal: unable to access 'https://github.com/boost-ext/ut/': Could not resolve host: github.com
    Cloning into 'ut-src'...
    fatal: unable to access 'https://github.com/boost-ext/ut/': Could not resolve host: github.com
    -- Had to git clone more than once:
              3 times.
    CMake Error at ut-subbuild/ut-populate-prefix/tmp/ut-populate-gitclone.cmake:31 (message):
      Failed to clone repository: 'https://github.com/boost-ext/ut'
```

> https://logs.nix.ci/?key=nixos/nixpkgs.178258&attempt_id=f1494718-8ffb-44f3-b33f-b88480a53853
