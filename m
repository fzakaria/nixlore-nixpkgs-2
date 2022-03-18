From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong and not configurable fontpath in `xwayland` used by `gdm`
Date: Fri, 18 Mar 2022 16:00:32 +0000
Message-ID: <155044.c1072551061@nixpkgs.nixlore.dev>
In-Reply-To: <155044@nixpkgs.nixlore.dev>
References: <155044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155044#issuecomment-1072551061
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gdm` is now using `wayland` by default (and I'm using it). I checked with `strace` and it appears that `Xwayland` only reads the `xkb` configuration file, but is not looking for any other `X` configuration file.

This post came to the same conclusion https://unix.stackexchange.com/questions/433184/how-can-i-configure-xwayland-to-set-notrapsignals-to-the-correct-value.
