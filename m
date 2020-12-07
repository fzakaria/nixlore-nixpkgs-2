From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: drop wayland dependency on Darwin
Date: Mon, 07 Dec 2020 05:26:54 +0000
Message-ID: <106070.rc537240118@nixpkgs.nixlore.dev>
In-Reply-To: <106070.rc537056858@nixpkgs.nixlore.dev>
References: <106070@nixpkgs.nixlore.dev> <106070.rc537056858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106070#discussion_r537240118
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -98,6 +98,7 @@ stdenv.mkDerivation rec {
>      python3
>      ruby
>      glib # for gdbus-codegen
> +  ] ++ optionals stdenv.isLinux [

Used `stdenv.lib.optionals` here, but left other `optionals` etc. unchanged.
