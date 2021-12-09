From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Thu, 09 Dec 2021 16:42:21 +0000
Message-ID: <149812.c990024344@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-990024344
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me it’s Qt applications crashing when I try to open File Dialog. I’m using NixOS 21.11 (there was no such bug in 21.05), i3wm, Adwaita Dark system theme, and adwaita-qt. For example **audacious** and **qtcreator** are crashing with these errors:
> 
> > (qtcreator:31572): GLib-GIO-ERROR **: 16:18:25.686: No GSettings schemas are installed on the system
> 
> > (.audacious-wrapped:39675): GLib-GIO-ERROR **: 16:20:43.314: No GSettings schemas are installed on the system
> 
> But not always. If I just reboot and try to open a file dialog in audacious it works. Until some point, don’t know at what moment it breaks.

This seems an entirely different issue
