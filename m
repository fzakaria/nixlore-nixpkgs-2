From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousai: Missing icons
Date: Mon, 13 Dec 2021 16:08:14 +0000
Message-ID: <150516.c992629881@nixpkgs.nixlore.dev>
In-Reply-To: <150516@nixpkgs.nixlore.dev>
References: <150516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150516#issuecomment-992629881
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more precise, I'm not using a dark theme setting but a theme called "adwaita-dark". My home-manager configuration looks like this:

```
  home-manager = {
    users.onny = {
      gtk = {
        enable = true;
        iconTheme = {
          name = "Adwaita-dark";
          package = pkgs.gnome3.adwaita-icon-theme;
        };
        theme = {
          name = "Adwaita-dark";
          package = pkgs.gnome3.gnome_themes_standard;
        };
      };
[...]
```

As you can see on the screenshot Gedit (or Nautilus, Gnome-Calculator, etc.) are following it, whereas mousai does not:
![20211213_17h07m04s_grim](https://user-images.githubusercontent.com/757752/145846749-eb807d39-7b80-4203-89d4-3ae9735db546.png)
