From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.6.12 -> 0.7.4
Date: Mon, 01 Feb 2021 00:05:10 +0000
Message-ID: <111510.rc567506756@nixpkgs.nixlore.dev>
In-Reply-To: <111510.patch.f8b0db1cfac8@nixpkgs.nixlore.dev>
References: <111510@nixpkgs.nixlore.dev> <111510.patch.f8b0db1cfac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111510#discussion_r567506756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-cli/default.nix b/pkgs/applications/networking/instant-messengers/signal-cli/default.nix
> @@ -1,13 +1,13 @@
> -{ stdenv, lib, fetchurl, makeWrapper, jre_headless, libmatthew_java, dbus, dbus_java }:
> +{ stdenv, lib, fetchurl, makeWrapper, openjdk11_headless, libmatthew_java, dbus, dbus_java }:

You need to replace all occurrences of jre_headless if this change is intentional.
