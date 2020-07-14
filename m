From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarchiver: 0.5.4.14 -> 0.5.4.15
Date: Tue, 14 Jul 2020 21:51:06 +0000
Message-ID: <92630.c658431654@nixpkgs.nixlore.dev>
In-Reply-To: <92630@nixpkgs.nixlore.dev>
References: <92630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92630#issuecomment-658431654
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running locally gives an error:

```
$ /nix/store/zqvnsaipsik5hqzh3zlhd6hpdy883nab-xarchiver-0.5.4.15/bin/xarchiver

(xarchiver:6728): Gtk-WARNING **: 18:48:55.317: Theme parsing error: gtk.css:1:432: negative values are not allowed.

(xarchiver:6728): GLib-GIO-ERROR **: 18:49:15.456: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap (core dumped)
```
