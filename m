From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Thu, 30 Jun 2022 18:04:46 +0000
Message-ID: <112677.c1171522652@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-1171522652
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need this for our network booted Pi 4s.

The `boot.loader.raspberrypi` options have *never been needed*, and are more harmful than beneficial. Since way before the introduction of the Raspberry Pi 4 those options have not actually been working as expected. They are present for *legacy* use of *really old* NixOS installs. The main change that matters here was [done in by mid 2019](https://github.com/NixOS/nixpkgs/pull/62462).

Anyway, if they're network booted, then the `boot.loader` options shouldn't apply, no?
