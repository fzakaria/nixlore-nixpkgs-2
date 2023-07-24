From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Mon, 24 Jul 2023 10:41:26 +0000
Message-ID: <244326.c1647663587@nixpkgs.nixlore.dev>
In-Reply-To: <244326@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#issuecomment-1647663587
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hugopl could you help with one point? I generate `gi` docs using [gi-docgen](https://gnome.pages.gitlab.gnome.org/gi-docgen/). The `GDK`/`GTK` docs have a `dependencies` block, that has hard-coded dependency URLs.

Is there a way to change `Browse documentation` link to local docsets?
```toml
  [dependencies."GObject-2.0"]
  name = "GObject"
  description = "The base type system library"
  docs_url = "https://docs.gtk.org/gobject/"

  [dependencies."Gio-2.0"]
  name = "Gio"
  description = "GObject Interfaces and Objects, Networking, IPC, and I/O"
  docs_url = "https://docs.gtk.org/gio/"

  [dependencies."cairo-1.0"]
  name = "cairo"
  description = "A 2D graphics library with support for multiple output devices"
  docs_url = "https://www.cairographics.org/manual/"
  ...
```
![Screenshot from 2023-07-24 13-31-29](https://github.com/NixOS/nixpkgs/assets/73298492/e4a3b1c6-d891-423d-bfe9-fb1ba8650765)
