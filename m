From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: fix cross-compiling across word-sizes
Date: Fri, 11 Nov 2022 22:50:27 +0000
Message-ID: <200772.c1312247977@nixpkgs.nixlore.dev>
In-Reply-To: <200772@nixpkgs.nixlore.dev>
References: <200772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200772#issuecomment-1312247977
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.raspberryPi.python3Packages.pybind11 pkgsCross.armv7l-hf-multiplatform.python3Packages.pybind11
