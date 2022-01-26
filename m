From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: fix build for darwin x86
Date: Wed, 26 Jan 2022 08:40:06 +0000
Message-ID: <156809.c1021980302@nixpkgs.nixlore.dev>
In-Reply-To: <156809@nixpkgs.nixlore.dev>
References: <156809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156809#issuecomment-1021980302
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 156809` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt514.full
- libsForQt515.full

  5 packages failed to build:

- brewtarget
- foxitreader
- goldendict
- libsForQt5.full
- python310Packages.pyqt5_with_qtwebkit

  8 packages built:

- cb2bib
- libsForQt5.qt5.qtwebkit
- libsForQt514.qt5.qtwebkit
- libsForQt515.qt5.qtwebkit
- lsd2dsl
- phantomjs2
- python39Packages.pyqt5_with_qtwebkit
- sleepyhead
