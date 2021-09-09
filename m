From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Thu, 09 Sep 2021 07:52:55 +0000
Message-ID: <136402.rc705079585@nixpkgs.nixlore.dev>
In-Reply-To: <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev> <136402.patch.b41d29dd3172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#discussion_r705079585
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -13,6 +13,7 @@
>  , withValgrind ? !stdenv.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind-light, valgrind-light
>  , enableGalliumNine ? stdenv.isLinux
>  , enableOSMesa ? stdenv.isLinux
> +, libclc
>  }:

Thanks for noticing. I added that condition.
