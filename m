From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.quazip: init
Date: Sat, 28 May 2022 10:19:05 +0000
Message-ID: <175084.c1140229552@nixpkgs.nixlore.dev>
In-Reply-To: <175084@nixpkgs.nixlore.dev>
References: <175084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175084#issuecomment-1140229552
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any qt6 program that depending on this lib so we can test it's functionality?


I used it to build PolyMC and it works. We probably don't have anything that depends on Qt6 build of this library in nixpkgs.

Also added `qt5compat` to `propagatedBuildInputs` because:
```cmake
find_dependency(Qt6 REQUIRED COMPONENTS Core Core5Compat)
```
