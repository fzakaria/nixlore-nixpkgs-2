From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mfcj470dw-cupswrapper: fixed issue #147793
Date: Wed, 01 Dec 2021 23:46:36 +0000
Message-ID: <148146.c984160123@nixpkgs.nixlore.dev>
In-Reply-To: <148146@nixpkgs.nixlore.dev>
References: <148146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148146#issuecomment-984160123
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thank you for getting this so quick! I added this package to my config as an overlay and was able to successfully print. 

I noticed that I need to add both the `cupswrapper` AND `lpr` driver to my config.  Only adding the `cupswrapper` would populate the database with an appropriate entry, but actually trying to select and print with it led to `file not found` errors in `cups` with a path into the `nix-store` (presumably looking for the LPR driver).  I admittedly haven't done much printing with NixOS but I did previously add a `brgenml1cupswrapper` compatible printer and adding that single driver to my config worked.  Can/should `mfcj470dw` work the same way?
