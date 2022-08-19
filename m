From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: assorted build cleanups
Date: Fri, 19 Aug 2022 08:40:49 +0000
Message-ID: <187252.rc949951085@nixpkgs.nixlore.dev>
In-Reply-To: <187252.rc949063892@nixpkgs.nixlore.dev>
References: <187252@nixpkgs.nixlore.dev> <187252.rc949063892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187252#discussion_r949951085
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -114,10 +114,6 @@ let
>          ++ optional (lib.versionAtLeast version "5.2" && lib.versionOlder version "5.4") ./gen-kheaders-metadata.patch;
>  
>        prePatch = ''

not sure about the rest but this bit needs to be done pre

https://github.com/NixOS/nixpkgs/commit/e9a1ba099fb3bf722fdc1bb8ddc1998ff0ec830a
