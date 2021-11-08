From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srain: init at 1.3.0
Date: Mon, 08 Nov 2021 02:59:33 +0000
Message-ID: <144992.rc744376190@nixpkgs.nixlore.dev>
In-Reply-To: <144992.patch.8ea080fa3591@nixpkgs.nixlore.dev>
References: <144992@nixpkgs.nixlore.dev> <144992.patch.8ea080fa3591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144992#discussion_r744376190
X-GitHub-Login: bobby285271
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

[The default build type is `plain`](https://nixos.org/manual/nixpkgs/unstable/#meson), is it okay to use the default?
[Seems that special measures are taken only when this is set to `debug`](https://github.com/SrainApp/srain/blob/bfe78c88a06f6f5485634e26c3ff3b5a3e22c41b/meson.build#L22-L26).

```suggestion
```
