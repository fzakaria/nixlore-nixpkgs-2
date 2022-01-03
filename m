From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: fix aarch64-darwin build
Date: Mon, 03 Jan 2022 02:42:56 +0000
Message-ID: <153220.c1003840902@nixpkgs.nixlore.dev>
In-Reply-To: <153220@nixpkgs.nixlore.dev>
References: <153220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153220#issuecomment-1003840902
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the derivation, seems like it was never intended to make `pulseaudio` buildable on Darwin, which is fine for now. It needs to be refactored (buildInputs etc) to get it to build properly.

All derivations which I've encountered just need ‘libpulseaudio`. From last nixpkgs-review I did, this fixed almost 80 builds.
