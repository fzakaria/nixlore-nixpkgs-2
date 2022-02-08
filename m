From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: 9.0.0 -> 9.0.1
Date: Tue, 08 Feb 2022 00:58:58 +0000
Message-ID: <158475.c1032102567@nixpkgs.nixlore.dev>
In-Reply-To: <158475@nixpkgs.nixlore.dev>
References: <158475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158475#issuecomment-1032102567
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `python39Packages.pillow` on macos 10.15

Tested on nixos against `staging-next` due to `gfortran` woes on staging. Built for python 3.9 & 3.10 there with `pillow`  `kivy`  `tilequant`  `mahotas`  `pydicom`  `pilkit`  `cairosvg`  `piexif`  `pytesseract`  `bokeh` `wordcloud` `faker` `pikepdf` `imageio` `python-mapnik` `imageio` for python 3.10.

Wonder if we should do as in #157872 and add a couple of the more heavily used or sensitive of these to `passthru.tests`.
