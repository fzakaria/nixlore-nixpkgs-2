From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 08:55:30 +0000
Message-ID: <172150.c1120829417@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1120829417
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador Thanks!

(Also, damn it, I’ve already read enough CMake today to last me a year... I’ll get to those as well, I promise, I really will.)

Right, my system also had kwayland, I forgot about that. The KDE people use [some sort of .pc generator][1] written in CMake that seems to produce uniformly broken pkg-config files, except I’m not sure if they are actually shipping them. Someone more versed in CMake should probably have a look at it.

[1]: https://api.kde.org/ecm/module/ECMGeneratePkgConfigFile.html
