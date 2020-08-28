From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12.1.1 is broken
Date: Fri, 28 Aug 2020 02:49:27 +0000
Message-ID: <96490.c682294844@nixpkgs.nixlore.dev>
In-Reply-To: <96490@nixpkgs.nixlore.dev>
References: <96490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96490#issuecomment-682294844
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try with this?
```console
$ USE_WOLFRAM_LD_LIBRARY_PATH=1 Mathematica
```
Although on my system I had to use this with 12.1.0 already.  I thought this was specific to my setup.

See also: https://mathematica.stackexchange.com/questions/220526/qt-plugins-in-mathematica-12-1
