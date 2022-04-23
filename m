From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frei0r: Not all plugins are installed
Date: Sat, 23 Apr 2022 21:39:24 +0000
Message-ID: <169321.c1107653415@nixpkgs.nixlore.dev>
In-Reply-To: <169321@nixpkgs.nixlore.dev>
References: <169321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169321#issuecomment-1107653415
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look and built frei0r from source to see if this was just a missing configuration option. I don't know why some of the plugins are not available for you, but baltan, bgsubtract0r, delay0r, delaygrab, lightgraffiti are built for me. Not sure about the bigsh0t ones, are they 1.8 only? The whole 1.7 sources do not seem to contain the word "bigsh0t".

rgbparade, scale0tilt, and vectorscope all seem to require an additional dependency named `gavl` http://gmerlin.sourceforge.net/gavl.html which seems to be an old library last updated in 2012. Gavl is not in nixpkgs, so it would need to be packaged first to make these plugins available.
