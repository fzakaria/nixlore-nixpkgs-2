From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Thu, 19 Nov 2020 06:51:19 +0000
Message-ID: <104160.rc526630516@nixpkgs.nixlore.dev>
In-Reply-To: <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r526630516
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +
> +  uuid = "pop-shell@system76.com";
> +
> +  makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Keyboard-driven layer for GNOME Shell which allows for quick and sensible navigation and management of windows";

Preference for <80 characters for description. If you would like to have an extended description, please use `longDescription`
```suggestion
    description = "Keyboard-driven layer for GNOME Shell";
```
