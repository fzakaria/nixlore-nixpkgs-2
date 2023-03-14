From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_mixer: fix path to timidity.cfg
Date: Tue, 14 Mar 2023 23:51:53 +0000
Message-ID: <221230.c1469016878@nixpkgs.nixlore.dev>
In-Reply-To: <221230@nixpkgs.nixlore.dev>
References: <221230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221230#issuecomment-1469016878
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not sure. Maybe!

Real clients certainly can detect MIDI playback failure and can log it (example: https://github.com/ihhub/fheroes2/commit/91f9899ad3a13e50cde136f9c2d65847badb52c8). But I'm not sure if nix's sandbox provides enough environment to play the sound for such a client (my worry is that `SDL2_mixer` might require a proper working audio backend like alsa).
