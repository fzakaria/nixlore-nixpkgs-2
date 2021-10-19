From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Tue, 19 Oct 2021 16:55:38 +0000
Message-ID: <142236.c946916730@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-946916730
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tarball seems to have a lot more files

tarball files ignoring *.po
```console
$ exa -TI '*.po' --group-directories-first pavucontrol-5.0
pavucontrol-5.0
├── doc
│  ├── Makefile.am
│  ├── Makefile.in
│  ├── README
│  ├── README.html
│  ├── README.html.in
│  └── style.css
├── m4
│  ├── ax_cxx_compile_stdcxx.m4
│  ├── ax_cxx_compile_stdcxx_11.m4
│  ├── intltool.m4
│  └── zp_lynx_doc.m4
├── po
│  ├── LINGUAS
│  ├── Makefile.in.in
│  ├── pavucontrol.pot
│  └── POTFILES.in
├── src
│  ├── cardwidget.cc
│  ├── cardwidget.h
│  ├── channelwidget.cc
│  ├── channelwidget.h
│  ├── devicewidget.cc
│  ├── devicewidget.h
│  ├── i18n.h
│  ├── mainwindow.cc
│  ├── mainwindow.h
│  ├── Makefile.am
│  ├── Makefile.in
│  ├── minimalstreamwidget.cc
│  ├── minimalstreamwidget.h
│  ├── pavuapplication.cc
│  ├── pavuapplication.h
│  ├── pavucontrol.cc
│  ├── pavucontrol.desktop.in
│  ├── pavucontrol.glade
│  ├── pavucontrol.h
│  ├── rolewidget.cc
│  ├── rolewidget.h
│  ├── sinkinputwidget.cc
│  ├── sinkinputwidget.h
│  ├── sinkwidget.cc
│  ├── sinkwidget.h
│  ├── sourceoutputwidget.cc
│  ├── sourceoutputwidget.h
│  ├── sourcewidget.cc
│  ├── sourcewidget.h
│  ├── streamwidget.cc
│  └── streamwidget.h
├── aclocal.m4
├── bootstrap.sh
├── compile
├── config.h.in
├── configure
├── configure.ac
├── depcomp
├── install-sh
├── intltool-extract.in
├── intltool-merge.in
├── intltool-update.in
├── LICENSE
├── Makefile.am
├── Makefile.in
├── missing
└── README
```
