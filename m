From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-systemmonitor: init at 5.21.1
Date: Sun, 21 Mar 2021 16:19:12 +0000
Message-ID: <117104.rc598303021@nixpkgs.nixlore.dev>
In-Reply-To: <117104.patch.274e162f3505@nixpkgs.nixlore.dev>
References: <117104@nixpkgs.nixlore.dev> <117104.patch.274e162f3505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117104#discussion_r598303021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-systemmonitor.nix b/pkgs/desktops/plasma-5/plasma-systemmonitor.nix
> @@ -0,0 +1,33 @@
> [...]
> +, ksysguard
> +, libksysguard
> +, qtbase
> +}:
> +
> +mkDerivation {
> +  name = "plasma-systemmonitor";
> +  meta.broken = lib.versionOlder qtbase.version "5.15.0";

This is missing description, homepage, maintainer and license.
