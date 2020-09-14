From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking GNOME 3.38 update in September
Date: Mon, 14 Sep 2020 20:23:51 +0000
Message-ID: <95248.c692293376@nixpkgs.nixlore.dev>
In-Reply-To: <95248@nixpkgs.nixlore.dev>
References: <95248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95248#issuecomment-692293376
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > switched from yelp to gnome-tour
> 
> I packaged gnome-tour already, so it will just have to be updated

Looking at my changes (it's been a while) it will need `librsvg` to render the pictures for the walk-through.

Also just a heads up I had to commit some sins (https://github.com/pbogdan/nixpkgs/commit/2cac0a1ab4f5709b2d403c3c0e24c9e2c1ceeaa7 https://github.com/pbogdan/nixpkgs/commit/be86a1a63a8029a39eaa4d47684a98398b84ddb9) to actually get a working GNOME session at the time. Likely just my own lack of knowledge / ignorance but `gdm` and `gnome-session` updates may need a careful review (I haven't actually updated my branch to the latest beta sources).
