From: "abmantis" <abmantis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus doesn't know how to open files, unless launched from terminal first
Date: Thu, 25 Jan 2024 01:01:55 +0000
Message-ID: <177900.c1909174668@nixpkgs.nixlore.dev>
In-Reply-To: <177900@nixpkgs.nixlore.dev>
References: <177900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177900#issuecomment-1909174668
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this issue with Hyprland, using wofi to launch nautilus. If it is launched from the terminal, it works fine.
I already have this overlay for hyprland, but it still does not work:

```nix
    (final: prev:
      {
        hyprland = prev.hyprland.overrideAttrs (old: {
          nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.wrapGAppsHook ];
        });
      })
```
