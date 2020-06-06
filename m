From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Sat, 06 Jun 2020 18:48:47 +0000
Message-ID: <89528.c640102665@nixpkgs.nixlore.dev>
In-Reply-To: <89528@nixpkgs.nixlore.dev>
References: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640102665
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be yet another version incompatibility problem. I propose merging https://github.com/NixOS/nixpkgs/pull/89565 (as it's built with 0.2 everywhere else too), and then see if we can get it to work if the system pipewire also is 0.2.

I asked upstream about these problems in https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/240#note_524378 - maybe 0.3 needs to support 0.2 clients for some time until we should switch.
