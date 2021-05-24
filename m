From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim-qt-unwrapped is not compiling
Date: Mon, 24 May 2021 09:32:37 +0000
Message-ID: <124198.c846915523@nixpkgs.nixlore.dev>
In-Reply-To: <124198@nixpkgs.nixlore.dev>
References: <124198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124198#issuecomment-846915523
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same problem with another CMake project on a nixos machine with flakes. CMake does work fine in the nix shell environment. It seems like that `/bin/sh` was not patched in the CMake test scripts or it is now unavailable in the build environment.

#124237 might fix this
