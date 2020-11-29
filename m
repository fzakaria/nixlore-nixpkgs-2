From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Sun, 29 Nov 2020 16:49:44 +0000
Message-ID: <105151.c735422918@nixpkgs.nixlore.dev>
In-Reply-To: <105151@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#issuecomment-735422918
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you envision something tike this faee4397a10cf53fbe5f5741c91724623a23b10c?

https://github.com/NixOS/nixpkgs/blob/faee4397a10cf53fbe5f5741c91724623a23b10c/pkgs%2Fbuild-support%2Fmake-desktopitem%2Fdefault.nix#L51-L58

This would allow  outputs of `makeDesktopItem` to be used as `buildInputs` in other derivations. (example 59076059a9c7de1176c83079237187cfc802c5e7)
