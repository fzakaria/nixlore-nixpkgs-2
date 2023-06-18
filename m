From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Sun, 18 Jun 2023 09:23:20 +0000
Message-ID: <238177.rc1233236781@nixpkgs.nixlore.dev>
In-Reply-To: <238177.rc1232991305@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev> <238177.rc1232991305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#discussion_r1233236781
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch b/pkgs/development/compilers/flutter/patches/flutter3/move-cache.patch

> What do you mean?
> For that we would have to build flutterengine, no?

As in, the current behavior is to link the engine artifacts during the build of the main `flutter` derivation, which causes longer build times when the artifacts are changed. I prefer this inconvenience to maintaining another patch.
