From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Fri, 10 Jun 2022 20:30:43 +0000
Message-ID: <101229.c1152716983@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1152716983
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ModuleNotFoundError: No module named '_scproxy'`

This started to happen on [staging-next](https://github.com/NixOS/nixpkgs/pull/177171) now: https://hydra.nixos.org/build/180102876
EDIT: Actually it fails to find `SystemConfiguration.h` when building `python3Minimal` but the build doesn't fail: https://hydra.nixos.org/build/180155843/nixlog/12
