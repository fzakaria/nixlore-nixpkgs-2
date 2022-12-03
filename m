From: "jariji" <jariji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solfege: add gdk-pixbuf to nativeBuildInputs
Date: Sat, 03 Dec 2022 10:34:49 +0000
Message-ID: <203892.c1336131323@nixpkgs.nixlore.dev>
In-Reply-To: <203892@nixpkgs.nixlore.dev>
References: <203892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203892#issuecomment-1336131323
X-GitHub-Login: jariji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% /nix/store/vaiag1zhpi2xagjmlqx4aib0c63mmjpp-solfege-3.23.4/bin/solfege 
Traceback (most recent call last):
  File "/nix/store/vaiag1zhpi2xagjmlqx4aib0c63mmjpp-solfege-3.23.4/share/solfege/solfege/startup.py", line 128, in start_gui
    solfege.win = w = MainWin(options, datadir)
  File "/nix/store/vaiag1zhpi2xagjmlqx4aib0c63mmjpp-solfege-3.23.4/share/solfege/solfege/mainwin.py", line 126, in __init__
    stock.SolfegeIconFactory(self, datadir)
  File "/nix/store/vaiag1zhpi2xagjmlqx4aib0c63mmjpp-solfege-3.23.4/share/solfege/solfege/stock.py", line 79, in __init__
    self.add_icons(d)
  File "/nix/store/vaiag1zhpi2xagjmlqx4aib0c63mmjpp-solfege-3.23.4/share/solfege/solfege/stock.py", line 35, in add_icons
    iconset = Gtk.IconSet(GdkPixbuf.Pixbuf.new_from_file(os.path.join(self.datadir, filename)))
gi.repository.GLib.GError: gdk-pixbuf-error-quark: Couldn’t recognize the image file format for file “/nix/store/vaiag1zhpi2xagjmlqx4aib0c63mmjpp-solfege-3.23.4/share/solfege/graphics/solfege.svg”
```
