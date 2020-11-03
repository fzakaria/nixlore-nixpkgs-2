From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 03 Nov 2020 09:13:17 +0000
Message-ID: <101796.rc516517121@nixpkgs.nixlore.dev>
In-Reply-To: <101796.rc516248094@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.rc516248094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r516517121
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libticonv/default.nix b/pkgs/development/libraries/libticonv/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv
> +, fetchurl
> +, pkgconfig

`pkg-config` is preferred over `pkgconfig`
