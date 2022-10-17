From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Mon, 17 Oct 2022 00:17:58 +0000
Message-ID: <196123.c1280105381@nixpkgs.nixlore.dev>
In-Reply-To: <196123@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#issuecomment-1280105381
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests` build on macos 10.15 & nixos x86_64. `pkgsMusl`, `pkgsStatic` & `pkgsCross.aarch64-multiplatform` variants still build.

This needs to be re-targeted at staging though.
