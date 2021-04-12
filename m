From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Mon, 12 Apr 2021 01:08:16 +0000
Message-ID: <116393.c817415329@nixpkgs.nixlore.dev>
In-Reply-To: <116393@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#issuecomment-817415329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hvassaa the tests try to create a directory outside of the sandbox:

```
schemas/touchegg-2.0.8/glib-2.0/schemas/ install
[100%] Built target touchegg
Install the project...
-- Install configuration: "Release"
CMake Error at cmake_install.cmake:46 (file):
  file cannot create directory: /usr/share/touchegg.  Maybe need
  administrative privileges.
make: *** [Makefile:127: install] Error 1
builder for '/nix/store/j0khdssfdfq7bh7hn1hyz6s7q6mizhwr-touchegg-2.0.8.drv' failed with exit code 2
error: build of '/nix/store/j0khdssfdfq7bh7hn1hyz6s7q6mizhwr-touchegg-2.0.8.drv' failed
```
