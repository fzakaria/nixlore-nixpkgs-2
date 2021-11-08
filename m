From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srain: init at 1.3.0
Date: Mon, 08 Nov 2021 13:10:41 +0000
Message-ID: <144992.rc744708860@nixpkgs.nixlore.dev>
In-Reply-To: <144992.rc744376190@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev> <144992.rc744376190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992#discussion_r744708860
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [
> +    gtk3 glib glib-networking dbus-glib
> +    libconfig libsoup libsecret openssl
> +    gnome.adwaita-icon-theme
> +  ];
> +
> +  mesonBuildType = "release";

Because [aur](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=srain-git) uses “release”, it shouldn't be necessary。

---

I resubmitted pr https://github.com/NixOS/nixpkgs/pull/145069
