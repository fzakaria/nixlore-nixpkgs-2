From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm4: skip check on darwin
Date: Sat, 30 Jul 2022 15:40:09 +0000
Message-ID: <183983.c1200230148@nixpkgs.nixlore.dev>
In-Reply-To: <183983@nixpkgs.nixlore.dev>
References: <183983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183983#issuecomment-1200230148
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Objection. Builds on darwin with `doCheck = stdenv.isLinux;`:

```
...
[380/383] Compiling C++ object demos/gtk-demo/gtkmm-demo.p/example_treeview_editable_cells.cc.o
[381/383] Compiling C++ object demos/gtk-demo/gtkmm-demo.p/example_treeview_liststore.cc.o
[382/383] Compiling C++ object demos/gtk-demo/gtkmm-demo.p/example_treeview_treestore.cc.o
[383/383] Linking target demos/gtk-demo/gtkmm-demo
buildPhase completed in 1 minutes 36 seconds
```
