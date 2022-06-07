From: "dasisdormax" <dasisdormax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astc-encoder: 3.6 -> 3.7
Date: Tue, 07 Jun 2022 10:37:37 +0000
Message-ID: <174408.c1148494278@nixpkgs.nixlore.dev>
In-Reply-To: <174408@nixpkgs.nixlore.dev>
References: <174408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174408#issuecomment-1148494278
X-GitHub-Login: dasisdormax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone.

From my testing, the version works fine on Linux machines, but the build fails on MacOS. I tried different build options but could not make it work. I always got error messages about unsupported CPU instructions, see the attached build log.

[MacOS build log](https://github.com/NixOS/nixpkgs/files/8852349/astc-encoder-3.7-nix-build-macos.log)

The version builds normally on my machine with the [upstream CMake build instructions](https://github.com/ARM-software/astc-encoder/blob/main/Docs/Building.md).

Does anyone have an idea what the problem could be and how to fix it? Otherwise, I would like to skip this version for now.
