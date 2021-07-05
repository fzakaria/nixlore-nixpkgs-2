From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 17:07:19 +0000
Message-ID: <129333.rc664056439@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.18b3042af149@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.18b3042af149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664056439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -1,89 +1,61 @@
> [...]
> +, python3Packages
> +, fetchFromGitHub
> +, wrapGAppsHook
> +, gobject-introspection
> +, imagemagick
> +, gtk3
> +, withIndicator ? true
> +, libappindicator-gtk3 ? null

```suggestion
, libappindicator-gtk3
```
