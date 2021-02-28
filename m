From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Sun, 28 Feb 2021 00:10:06 +0000
Message-ID: <106599.c787207760@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-787207760
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a slightly different approach towards the `dontWrapQtApps` issue - by not adding by default `qt5.qtbase` to `buildInputs` of GR derivations unconditionally. I also figured out why some packages failed in `master` and not in my branch - https://github.com/NixOS/nixpkgs/pull/113515#issuecomment-787125558 . I rebased everything and ran a `nixpkgs-review` locally before pushing. It should all be ready now for a final approval.
