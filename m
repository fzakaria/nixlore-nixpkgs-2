From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tartube: 2.4.093 -> 2.4.165
Date: Mon, 21 Mar 2022 16:40:02 +0000
Message-ID: <165132.c1074137494@nixpkgs.nixlore.dev>
In-Reply-To: <165132@nixpkgs.nixlore.dev>
References: <165132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165132#issuecomment-1074137494
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken

```
Traceback (most recent call last):
  File "/nix/store/nlx1gs5ng5f4yfwszxn1vcqjx3gdpb6d-tartube-2.3.447/lib/python3.9/site-packages/tartube/mainapp.py", line 2926, in do_activate
    self.start()
  File "/nix/store/nlx1gs5ng5f4yfwszxn1vcqjx3gdpb6d-tartube-2.3.447/lib/python3.9/site-packages/tartube/mainapp.py", line 3017, in start
    self.main_win_obj = mainwin.MainWin(self)
  File "/nix/store/nlx1gs5ng5f4yfwszxn1vcqjx3gdpb6d-tartube-2.3.447/lib/python3.9/site-packages/tartube/mainwin.py", line 744, in __init__
    self.setup_pixbufs()
  File "/nix/store/nlx1gs5ng5f4yfwszxn1vcqjx3gdpb6d-tartube-2.3.447/lib/python3.9/site-packages/tartube/mainwin.py", line 881, in setup_pixbufs
    self.setup_composite_pixbufs(icon_dir_path)
  File "/nix/store/nlx1gs5ng5f4yfwszxn1vcqjx3gdpb6d-tartube-2.3.447/lib/python3.9/site-packages/tartube/mainwin.py", line 981, in setup_composite_pixbufs
    pixbuf = self.apply_pixbuf_overlay(
  File "/nix/store/nlx1gs5ng5f4yfwszxn1vcqjx3gdpb6d-tartube-2.3.447/lib/python3.9/site-packages/tartube/mainwin.py", line 1015, in apply_pixbuf_overlay
    overlay_pixbuf = GdkPixbuf.Pixbuf.new_from_file(
gi.repository.GLib.GError: g-file-error-quark: Failed to open file “/nix/store/nlx1gs5ng5f4yfwszxn1vcqjx3gdpb6d-tartube-2.3.447/lib/python3.9/site-packages/tartube/icons/overlays/overlay_br.png”: No such file or directory (4)
```
