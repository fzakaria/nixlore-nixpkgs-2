From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sd-card: add armv7l rpi4 support, add extraRpiFirmwareConfig option
Date: Mon, 04 Oct 2021 22:25:39 +0000
Message-ID: <132677.c933902732@nixpkgs.nixlore.dev>
In-Reply-To: <132677@nixpkgs.nixlore.dev>
References: <132677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132677#issuecomment-933902732
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry, it seems I've missed this particular PR.

I'm not too fond in front-loading even-more device-specific complexity in the image builds, especially adding options *people rely on*, when I plan to figure out a good happy path to remove all of this in a close enough future.

I'm not saying "no", not rejecting, just saying. Though this prompted me into [finally writing down what I have in mind for the future of NixOS on ARM](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm/15346).
