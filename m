From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify font PR review
Date: Sun, 19 Jul 2020 16:22:05 +0000
Message-ID: <93108.c660671168@nixpkgs.nixlore.dev>
In-Reply-To: <93108@nixpkgs.nixlore.dev>
References: <93108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93108#issuecomment-660671168
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pango-view can output images with `--no-display --output=foo.png`.

There is also ImageMagick, even simpler since I think you can just copy his script: https://dev.to/danburzo/how-to-make-png-font-samples-with-imagemagick-part-1-29p8

A better test might be rendering in a browser and taking a screenshot, like [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/firefox.nix), but this requires a VM and messing around with `fc-list` to find the font name, so probably isn't worth it.
