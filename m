From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita 1.0.1, pangomm 2.50.0
Date: Fri, 07 Jan 2022 16:03:38 +0000
Message-ID: <153235.r846752883@nixpkgs.nixlore.dev>
In-Reply-To: <153235@nixpkgs.nixlore.dev>
References: <153235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153235#pullrequestreview-846752883
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, the build fails on my system
```

Dependency gtk4 found: NO found 4.4.1 but need: '>= 4.5.0'
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency gtk4 found: NO 

src/meson.build:228:0: ERROR: Invalid version of dependency, need 'gtk4' ['>= 4.5.0'] found '4.4.1'.

A full log can be found at /build/source/build/meson-logs/meson-log.txt
error: builder for '/nix/store/zaw5xa1wxljf2i2v87083kd5ssxcy7f3-libadwaita-1.0.1.drv' failed with exit code 1
```
