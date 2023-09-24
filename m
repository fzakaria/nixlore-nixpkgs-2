From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.7.2
Date: Sun, 24 Sep 2023 19:56:52 +0000
Message-ID: <256860.c1732656216@nixpkgs.nixlore.dev>
In-Reply-To: <256860@nixpkgs.nixlore.dev>
References: <256860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256860#issuecomment-1732656216
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realised that `gdallocationinfo` command executed in failing test is not the one which we get when we run `gdallocationinfo` in nix-shell.

The test is calling `swig/python/gdal-utils/osgeo_utils/samples/gdallocationinfo.py` and in nix-shell we call binary build from `apps/gdallocationinfo.cpp`.
