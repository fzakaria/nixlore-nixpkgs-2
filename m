From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adobe-reader (acroreader) fails with `libgdk_pixbuf_xlib-2.0.so.0: cannot open shared object file`
Date: Sun, 30 Aug 2020 18:24:44 +0000
Message-ID: <96683.c683453502@nixpkgs.nixlore.dev>
In-Reply-To: <96683@nixpkgs.nixlore.dev>
References: <96683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96683#issuecomment-683453502
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.adobe-reader.override { gdk-pixbuf = pkgs.gdk-pixbuf-xlib; }` results in:
```
result/libexec/adobe-reader/bin/acroread 
/nix/store/pbg8n91ysx5ancdvfvi4g2dgrg5gc5w9-adobe-reader-9.5.5-1/libexec/adobe-reader/Reader/intellinux/bin/acroread: error while loading shared libraries: libgdk_pixbuf_xlib-2.0.so.0: wrong ELF class: ELFCLASS64
```
