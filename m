From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: update to gnome 43
Date: Sun, 08 Jan 2023 13:20:42 +0000
Message-ID: <209559.rc1064141821@nixpkgs.nixlore.dev>
In-Reply-To: <209559.rc1064100120@nixpkgs.nixlore.dev>
References: <209559@nixpkgs.nixlore.dev> <209559.rc1064100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209559#discussion_r1064141821
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nautilus-open-any-terminal/default.nix b/pkgs/tools/misc/nautilus-open-any-terminal/default.nix
> @@ -52,7 +52,7 @@ python3.pkgs.buildPythonPackage rec {
>      glib-compile-schemas "$out/share/glib-2.0/schemas"
>    '';
>  
> -  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-3.0";
> +  PKG_CONFIG_LIBNAUTILUS_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/lib/nautilus/extensions-4";

sure. are there plans to provide something like `nautilus-with-extensions`? This would get rid of all these link problems.
