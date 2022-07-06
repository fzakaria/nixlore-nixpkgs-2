From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adl: init at 3.0.1
Date: Wed, 06 Jul 2022 20:47:21 +0000
Message-ID: <179942.c1176718861@nixpkgs.nixlore.dev>
In-Reply-To: <179942@nixpkgs.nixlore.dev>
References: <179942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179942#issuecomment-1176718861
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `./results/adl/bin/adl` doesn't show anything.

Should be something like this: https://asciinema.org/a/0ZGkTdpYtk0dbihEKkcxxszvN

But I think for it to work you should have logged in with [trackma](https://github.com/NixOS/nixpkgs/blob/2d48f0c18abe235f74679cd18b5e03adae4669af/pkgs/tools/misc/trackma/default.nix). That's why in my example it got pre-populated with those animes.

Edit: `adl` basically wraps [trackma](https://github.com/NixOS/nixpkgs/blob/2d48f0c18abe235f74679cd18b5e03adae4669af/pkgs/tools/misc/trackma/default.nix) (used to track progress) and [anime-downloader](https://github.com/NixOS/nixpkgs/blob/2d48f0c18abe235f74679cd18b5e03adae4669af/pkgs/applications/video/anime-downloader/default.nix) (used to download) together so its easier to integrate those.
