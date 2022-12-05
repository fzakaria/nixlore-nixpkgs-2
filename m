From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi does not enable "Hardware acceleration" and WebGL.
Date: Mon, 05 Dec 2022 12:55:00 +0000
Message-ID: <204109.c1337292432@nixpkgs.nixlore.dev>
In-Reply-To: <204109@nixpkgs.nixlore.dev>
References: <204109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204109#issuecomment-1337292432
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem with vivaldi from `nixpkgs-unstable`, with rest of my system based on `nixos-22.11`. ~~Pretty major, prevents playing Youtube videos for me.~~ Edit: seems this is something else in my config, and (probably?) unrelated.

Running X11, not wayland, but getting the same wayland-related errors.

`--use-gl=desktop` and `--disable-gpu` did not help for me.

Seemingly related discussion from the vivaldi forums: https://forum.vivaldi.net/topic/78565/can-t-start-vivaldi-after-upgrade-to-5-4/10
