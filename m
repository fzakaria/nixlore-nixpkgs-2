From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix build with musl
Date: Thu, 24 Nov 2022 20:45:52 +0000
Message-ID: <202618.rc1031815302@nixpkgs.nixlore.dev>
In-Reply-To: <202618.rc1031679660@nixpkgs.nixlore.dev>
References: <202618@nixpkgs.nixlore.dev> <202618.rc1031679660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202618#discussion_r1031815302
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -68,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ] ++ lib.optionals stdenv.hostPlatform.isMusl [
>      ./quark_init_on_demand.patch
>      ./gobject_init_on_demand.patch
> +    ./glib-tests-cxx-sentinel.patch

Done
