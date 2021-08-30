From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grilo: add patch for CVE-2021-39365
Date: Mon, 30 Aug 2021 22:41:46 +0000
Message-ID: <136167.c908754208@nixpkgs.nixlore.dev>
In-Reply-To: <136167@nixpkgs.nixlore.dev>
References: <136167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136167#issuecomment-908754208
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136167` at f4153fb0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- empathy (gnome.empathy)
- gnome-photos (gnome.gnome-photos)
- gnome.cheese
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-music
- gnome.gnome-online-miners
- grilo (gnome.grilo)
- grilo-plugins (gnome.grilo-plugins)
- gnome.totem
- phosh

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/grilo/default.nix:20:5:
```
   |
20 |     (fetchpatch {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/grilo/default.nix:50:5:
```
   |
50 |     license = licenses.lgpl2;
   |     ^
```
