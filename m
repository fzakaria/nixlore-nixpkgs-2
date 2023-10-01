From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openbangla-keyboard: 2.0.0 -> unstable-2023-07-21; add fcitx5 support
Date: Sun, 01 Oct 2023 16:11:43 +0000
Message-ID: <258314.c1742127273@nixpkgs.nixlore.dev>
In-Reply-To: <258314@nixpkgs.nixlore.dev>
References: <258314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258314#issuecomment-1742127273
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the `openbangla-keyboard` derivation should be deprecated (placed in aliases.nix with a message suggesting `ibus-engines.openbangla-keyboard` and `fcitx5-openbangla-keyboard`) since the build fails with

```
 > CMake Error at CMakeLists.txt:79 (message):
>   Please set atleast ENABLE_IBUS or ENABLE_FCITX to be ON to build a backend
```

Besides that, both of `ibus-engines.openbangla-keyboard` and `fcitx5-openbangla-keyboard` build.
