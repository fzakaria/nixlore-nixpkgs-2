From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorgserver: override build OS name
Date: Tue, 13 Jul 2021 20:28:05 +0000
Message-ID: <130080.rc669086395@nixpkgs.nixlore.dev>
In-Reply-To: <130080.patch.4b4c8650a8dc@nixpkgs.nixlore.dev>
References: <130080@nixpkgs.nixlore.dev> <130080.patch.4b4c8650a8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130080#discussion_r669086395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -659,6 +659,8 @@ self: super:
>            "--with-xkb-output=$out/share/X11/xkb/compiled"
>            "--with-log-dir=/var/log"
>            "--enable-glamor"
> +
> +          "--with-os-name=Nix" # r13y, embeds the build machine's kernel version otherwise

```suggestion
          "--with-os-name=Nix" # r13y, embeds the build machine's kernel version otherwise
```
