From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Mon, 30 Aug 2021 00:35:15 +0000
Message-ID: <135832.c907914368@nixpkgs.nixlore.dev>
In-Reply-To: <135832@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#issuecomment-907914368
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. On macos 10.15:
```
builder for '/nix/store/rmv0vw9p7ynb7avnsf1yjr57701ha68i-python3.8-pythran-0.9.12.drv' failed with exit code 1
...
OSError: dlopen(/nix/store/24pj2503xx3hspq0jxzfs315p545w8a1-clang-7.1.0-lib/lib/libgomp.dylib, 6): image not found
```
Edit: disregard - already broken in master.
