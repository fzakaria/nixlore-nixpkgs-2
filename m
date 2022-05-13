From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gstreamer separate gtk
Date: Fri, 13 May 2022 16:16:02 +0000
Message-ID: <172887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172887
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gnome iso has gstreamer twice due to some gnome apps needing gst good
```
/nix/store/rwpar8j9f3zcn05wm2hf9dya9rn5v8bb-gst-plugins-good-1.20.1                                    	   7.8M	 276.4M
/nix/store/wmajgg8q1x09ilfmvl03qhfrq2bc0v5a-gst-plugins-good-1.20.1                                    	   7.8M	 385.4M
```

it is due to https://github.com/NixOS/nixpkgs/blob/99926bcb973c0da0291b3fa21aa846ed46326234/pkgs/desktops/gnome/core/totem/default.nix#L59

arch puts the gtk lib in to a separate [output](https://github.com/archlinux/svntogit-packages/blob/0a54c8c648241f94c8fbc5f0d256c51eaef798b2/trunk/PKGBUILD#L12-L16). we could do the same thing
https://archlinux.org/packages/extra/x86_64/gst-plugin-gtk/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172887
