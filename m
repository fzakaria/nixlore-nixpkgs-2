From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousai: Missing icons
Date: Fri, 17 Dec 2021 07:45:11 +0000
Message-ID: <150516.c996505585@nixpkgs.nixlore.dev>
In-Reply-To: <150516@nixpkgs.nixlore.dev>
References: <150516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150516#issuecomment-996505585
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh thanks for the note, dark mode does indeed work with Gtk4 and libadwaita by creating the file `~/.config/gtk-4.0/settings.ini` with following content:
```
[Settings]
gtk-application-prefer-dark-theme=true
```
Putting `gnome.adwaita-icon-theme` into `buildInputs` didn't solve the problem with the missing icons :,(
