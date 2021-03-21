From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-systemmonitor: init at 5.21.1
Date: Sun, 21 Mar 2021 23:07:50 +0000
Message-ID: <117104.rc598353337@nixpkgs.nixlore.dev>
In-Reply-To: <117104.rc598303021@nixpkgs.nixlore.dev>
References: <117104@nixpkgs.nixlore.dev> <117104.rc598303021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117104#discussion_r598353337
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

If you take a look at the search website https://search.nixos.org/packages?channel=20.09&show=plasma5.kde-gtk-config&from=0&size=50&sort=relevance&query=plasma you can see that a lot of plasma packages miss all those infos which is not great.
