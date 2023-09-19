From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Tue, 19 Sep 2023 08:06:33 +0000
Message-ID: <247766.rc1329734622@nixpkgs.nixlore.dev>
In-Reply-To: <247766.rc1328887649@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.rc1328887649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1329734622
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -72,20 +76,65 @@ in
> [...]
> +
> +        https://github.com/flatpak/xdg-desktop-portal/blob/main/doc/portals-conf.rst
> +
> +        If you simply want to keep the behaviour in < 1.17, which uses the first
> +        portal implementation found in lexicographical order, use the following:
> +
> +        xdg.portal.config.default = "*";
> +      '';

I think warnings like this are useful for people rolling their own DE. A lot of people unfortunately do not read changelogs and the old behaviour is not very predictable. I agree that we should provide working out-of-the-box config for DEs we manage.
