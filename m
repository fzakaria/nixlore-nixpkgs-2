From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator fails to build in nixus-unstable
Date: Tue, 03 Oct 2023 17:00:36 +0000
Message-ID: <258786.c1745378138@nixpkgs.nixlore.dev>
In-Reply-To: <258786@nixpkgs.nixlore.dev>
References: <258786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258786#issuecomment-1745378138
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/258394 merged to [nixpkgs-unstable](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/pkgs/development/tools/qtcreator/default.nix) now, it should be merged into the `nixos-unstable` branch soon


A temporary solution is install qtcreator form `nixpkgs-unstable`

`nix profile install github:nixos/nixpkgs/nixpkgs-unstable#qtcreator`
