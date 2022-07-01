From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Fri, 01 Jul 2022 03:08:43 +0000
Message-ID: <175197.rc911580775@nixpkgs.nixlore.dev>
In-Reply-To: <175197.patch.4cb1c832e4e8@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.patch.4cb1c832e4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r911580775
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaysettings/default.nix b/pkgs/applications/misc/swaysettings/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    gettext
> +    meson
> +    ninja
> +    pkg-config
> +    python3Full

```suggestion
    python3
```

The full Python is for interactive use primarily.
