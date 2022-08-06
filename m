From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gimp needs a more recent cairo or green fringe will appear on text
Date: Sat, 06 Aug 2022 08:01:43 +0000
Message-ID: <185385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185385
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When adding a text in Gimp, a green border is visible:

![image](https://user-images.githubusercontent.com/2164118/183240016-c531d542-c119-46f1-937c-ddc1830c89d7.png)

However, I would expect something like that:

![image](https://user-images.githubusercontent.com/2164118/183240026-63fb4425-bdff-492c-aff3-605c8eedb9a1.png)

After [some investigations](https://gitlab.gnome.org/GNOME/gimp/-/issues/8455), a [fix has been applied upstream](https://gitlab.gnome.org/GNOME/gimp/-/issues/6210) on both Gimp (need 3.10.30) and [Cairo](https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/114) (need 1.18 apparently). However, in NixOs Cairo 1.16 is used instead, so I guess it is necessary to upgrade cairo.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add some text on gimp, say white text on black background

### Expected behavior

I expect 

### Notify maintainers

Cairo does not have maintainers so I'm pinging random people that contributed:

@jtojnar @vcunat @jiegec @alyssais @EggBaconAndSpam @dtzWill @trofi @samuelgrf 

### Metadata

Running NixOs 1ffba9f2f68 with KDE Plasma.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185385
