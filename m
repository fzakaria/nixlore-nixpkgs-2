From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] mariadb: 10.4.14 -> 10.4.15 (CVE-2020-15180)
Date: Fri, 23 Oct 2020 15:51:09 +0000
Message-ID: <101463.c715425435@nixpkgs.nixlore.dev>
In-Reply-To: <101463@nixpkgs.nixlore.dev>
References: <101463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101463#issuecomment-715425435
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there anyone that can judge on the baseline of failed kde packages? The unstable PR looked more healthy.

*EDIT*:

This looks fine after all:
```
CMake Error at CMakeLists.txt:27 (find_package):
  Could not find a configuration file for package "Qt5" that is compatible
  with requested version "5.13.0".

  The following configuration files were considered but not accepted:

    /nix/store/ggggca1rln77a3nhcrp92f67hhr11sc0-qtbase-5.12.7-dev/lib/cmake/Qt5/Qt5Config.cmake, version: 5.12.7
```
Those failures are probably almost all the same.
