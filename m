From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: Patch cmake files to correctly locate libs
Date: Tue, 11 Aug 2020 23:10:43 +0000
Message-ID: <95112.c672345395@nixpkgs.nixlore.dev>
In-Reply-To: <95112@nixpkgs.nixlore.dev>
References: <95112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95112#issuecomment-672345395
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `nixpkgs-review` is fine:

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:
- calligra

- gimpPlugins.focusblur

- gimpPlugins.texturize

- photivo

- photoflow

- python27Packages.pyexiv2

- python37Packages.py3exiv2

- python38Packages.py3exiv2

  110 packages built:
- cataract

- cataract-unstable

- darktable

- deja-dup

- digikam (digikam5)

- dolphin

- doodle

- dragon

- dropbox-cli

- elisa

- empathy

- exiv2

- geeqie

- gegl_0_4

- gexiv2

- gimp

- gimp-with-plugins

- gimpPlugins.exposureBlend

- gimpPlugins.fourier

- gimpPlugins.gap

- gimpPlugins.gimplensfun

- gimpPlugins.gmic

- gimpPlugins.lightning

- gimpPlugins.lqrPlugin

- gimpPlugins.resynthesizer

- gimpPlugins.ufraw

- gimpPlugins.waveletSharpen

- gmic-qt-krita (gmic_krita_qt)

- gnome-photos

- gnome3.cheese

- gnome3.file-roller

- gnome3.gnome-books

- gnome3.gnome-boxes

- gnome3.gnome-color-manager

- gnome3.gnome-contacts

- gnome3.gnome-control-center

- gnome3.gnome-documents

- gnome3.gnome-terminal

- gnome3.gnome-tweak-tool

- gnome3.gnome-user-share

- gnome3.nautilus

- gnome3.nautilus-python

- gnome3.shotwell

- gnome3.totem

- gnome3.tracker-miners

- gnomeExtensions.gsconnect

- gnunet

- gnunet-gtk

- gnunet_git

- gpscorrelate

- gramps

- gthumb

- gwenview

- hugin

- k3b

- kde-cli-tools

- kdeApplications.baloo-widgets

- kdeApplications.dolphin-plugins

- kdeApplications.kdegraphics-thumbnailers

- kdeApplications.kdenlive

- kdeApplications.kfind

- kdeApplications.kio-extras

- kdeApplications.kolourpaint

- libsForQt5.libkexiv2 (kdeApplications.libkexiv2)

- kdeApplications.okular

- libsForQt5.baloo (kdeFrameworks.baloo)

- libsForQt5.kfilemetadata (kdeFrameworks.kfilemetadata)

- kdeplasma-addons

- kdev-php

- kdev-python

- kdevelop

- kdevelop-unwrapped

- kile

- kmenuedit

- krename (krename-qt5)

- krita

- krohnkite

- kwin-tiling

- libextractor

- plasma5.khotkeys (libsForQt5.khotkeys)

- luminanceHDR

- mythtv

- nomacs

- pantheon.elementary-greeter

- pantheon.elementary-photos

- pantheon.extra-elementary-contracts

- pantheon.switchboard-plug-pantheon-shell

- pantheon.switchboard-with-plugs

- pantheon.wingpanel-with-indicators

- pdf2djvu

- peruse

- photoqt

- phototonic

- plasma-browser-integration

- plasma-desktop

- plasma-workspace

- plasma5.powerdevil

- plasma5.systemsettings

- qgis

- qgis-unwrapped

- qimgv

- rapid-photo-downloader

- strigi

- tellico

- ufraw

- variety

- vdrPlugins.xineliboutput

- viewnior

- viking

- wacomtablet

The packages that failed to build also failed to build locally without this pull request, so I don't think the failures are related.
