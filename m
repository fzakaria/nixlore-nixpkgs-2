From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating Pharo to the latest version
Date: Thu, 12 Nov 2020 19:26:32 +0000
Message-ID: <97138.c726289383@nixpkgs.nixlore.dev>
In-Reply-To: <97138@nixpkgs.nixlore.dev>
References: <97138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97138#issuecomment-726289383
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the reference, I was able to just use official binary distribution of pharo without too much pain.

I needed to:

* patch `pharo` shell script to not use absolute paths like `/bin/fgrep`
* `patchelf` actual pharo binary
* add libX11, libGL and freetype to LD_LIBRARY_PATH
