From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?adwaita-qt:_dark_theme_for_Qt_applications_doesn=E2=80=99t_work?= =?utf-8?q?_on_NixOS_20.09?=
Date: Mon, 14 Sep 2020 21:57:52 +0000
Message-ID: <98009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98009
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to work before 20.09 on `nixos-unstable` channel.

Here https://github.com/unclechu/nixos-config/blob/41e8bc34a12d018f645cfabcd892cab381e583c1/configuration.nix#L144-L148 I’m setting Qt theme:

``` nix
  qt5 = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };
```

If I for instance run `vlc` I see this error message telling me that `adwaita-dark` is an incorrect style value:

```
VLC media player 3.0.11.1 Vetinari (revision 3.0.11.1-0-g52483f3ca2)
[0000000000649610] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
QApplication: invalid style override 'adwaita-dark' passed, ignoring it.
	Available styles: Windows, Fusion
```

Same story for other apps like `smplayer`, `audacious` and `psi-plus`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98009
