From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: support cross-compilation by disabling introspection and vala
Date: Sun, 23 May 2021 11:56:46 +0000
Message-ID: <123936.rc637534811@nixpkgs.nixlore.dev>
In-Reply-To: <123936.rc637293395@nixpkgs.nixlore.dev>
References: <123936@nixpkgs.nixlore.dev> <123936.rc637293395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123936#discussion_r637534811
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -6,8 +6,10 @@
>  , udev
>  , glib
>  , gobject-introspection
> +, withIntrospection ? stdenv.buildPlatform == stdenv.hostPlatform

Done for libgudev. Will also change this for other libraries.
