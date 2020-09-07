From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use xrdp with pantheon desktop?
Date: Mon, 07 Sep 2020 15:48:37 +0000
Message-ID: <97358.c688404171@nixpkgs.nixlore.dev>
In-Reply-To: <97358@nixpkgs.nixlore.dev>
References: <97358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97358#issuecomment-688404171
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe remote desktop on gnome is builtin without using the xrdp.
We instead use pipewire and `gnome3.gnome-remote-desktop`.
```
services.gnome3.gnome-remote-desktop = true;
```

But I don't think pantheon has support for this (or I've never tested it).
My main hunch is, if it was support and could work, I haven't backported latest pipewire support to pantheon's fork of mutter, so it will be broken.
