From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-abc: 0.21.5 -> 0.21.10
Date: Wed, 08 Jul 2020 09:58:32 +0000
Message-ID: <92640.c655419689@nixpkgs.nixlore.dev>
In-Reply-To: <92640@nixpkgs.nixlore.dev>
References: <92640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92640#issuecomment-655419689
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like the variant without gui `bitcoind-abc` doesn't build anymore:
```
builder for '/nix/store/72a1vsxa4x1nrj9r7phxhl3ykx3l3xay-bitcoind-abc-0.21.10.drv' failed with exit code 1; last 10 log lines:
      qt5-config.cmake
  
    Add the installation prefix of "Qt5" to CMAKE_PREFIX_PATH or set "Qt5_DIR"
    to a directory containing one of the above files.  If "Qt5" provides a
    separate development package or SDK, be sure it has been installed.
  
  
  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
  See also "/build/source/build/CMakeFiles/CMakeError.log".
```
