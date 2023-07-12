From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3kb-switch: init at 1.3
Date: Wed, 12 Jul 2023 09:39:41 +0000
Message-ID: <243032.rc1260907818@nixpkgs.nixlore.dev>
In-Reply-To: <243032@nixpkgs.nixlore.dev>
References: <243032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243032#discussion_r1260907818
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/g3kb-switch/default.nix b/pkgs/desktops/gnome/extensions/g3kb-switch/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sed -i 's=\\\''${prefix}/==g' CMakeLists.txt
> +    install -d $out/share/gnome-shell/extensions
> +    cp -r extension/g3kb-switch@g3kb-switch.org -t $out/share/gnome-shell/extensions
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lyokha/g3kb-switch";
> +    description = "CLI keyboard layout switcher for Gnome Shell";

```suggestion
    description = "CLI keyboard layout switcher for GNOME Shell";
```
