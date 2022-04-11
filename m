From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.3.0 -> 4.3.1
Date: Mon, 11 Apr 2022 18:54:29 +0000
Message-ID: <168304.c1095435307@nixpkgs.nixlore.dev>
In-Reply-To: <168304@nixpkgs.nixlore.dev>
References: <168304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168304#issuecomment-1095435307
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ttyd is failing to build, investigating...

Probably something in the cmake support files from libwebsockets.

```
CMake Error at /nix/store/pp182k8lnpr4ab8b8d1r7cwrpnczfl2p-libwebsockets-4.3.1/lib/cmake/libwebsockets/libwebsockets-config.cmake:35 (include):
  include could not find requested file:

    LwsCheckRequirements
Call Stack (most recent call first):
  CMakeLists.txt:54 (find_package)
```
