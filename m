From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add fuzzel
Date: Mon, 06 Jul 2020 05:11:55 +0000
Message-ID: <92390.rc449986677@nixpkgs.nixlore.dev>
In-Reply-To: <92390.patch.2c06cb3b8393@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev> <92390.patch.2c06cb3b8393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390#discussion_r449986677
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "12jv5iwmksygw8nfkxbd9rbi03wnpgb30hczq009aqgy7lyi5zmp";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config meson ninja scdoc git ];
> +  buildInputs = [ wayland pixman cairo librsvg wayland-protocols  wlroots libxkbcommon tllist fcft ];
> +
> +  meta = with lib; {
> +    description = "Wayland-native application launcher, similar to rofi´s drun mode.";

The apostrophe is u+2019, and we also do not like periods:

```suggestion
    description = "Wayland-native application launcher, similar to rofi’s drun mode";
```
