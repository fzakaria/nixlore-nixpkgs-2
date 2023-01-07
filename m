From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Sat, 07 Jan 2023 14:23:25 +0000
Message-ID: <207339.c1374497558@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1374497558
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding
```nix
{
  gtk = {
    enable = true;
    theme = {
      package = pkgs.gnome.gnome-themes-extra;
      name = "Adwaita-dark";
    };
  };
}
```
to _home-manager_ fixed it for me.
