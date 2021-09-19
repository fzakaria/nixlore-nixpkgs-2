From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Sun, 19 Sep 2021 01:08:25 +0000
Message-ID: <136402.rc711663359@nixpkgs.nixlore.dev>
In-Reply-To: <136402.rc702472564@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.rc702472564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r711663359
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -13,6 +13,7 @@
>  , withValgrind ? !stdenv.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind-light, valgrind-light
>  , enableGalliumNine ? stdenv.isLinux
>  , enableOSMesa ? stdenv.isLinux
> +, libclc

i suggested it before, but it seem not to be done yet

https://github.com/NixOS/nixpkgs/issues/89187#issuecomment-636227881
https://github.com/NixOS/nixpkgs/pull/111065#issuecomment-879325651
