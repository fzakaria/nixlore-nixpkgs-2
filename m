From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Thu, 30 Jun 2022 19:30:18 +0000
Message-ID: <112677.c1171596797@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-1171596797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `boot.loader.raspberrypi` options have _never been needed_, and are more harmful than beneficial. Since way before the introduction of the Raspberry Pi 4 those options have not actually been working as expected. They are present for _legacy_ use of _really old_ NixOS installs. The main change that matters here was [done in by mid 2019](https://github.com/NixOS/nixpkgs/pull/62462)

How else should you boot then?



> Anyway, if they're network booted, then the `boot.loader` options shouldn't apply, no?

yeah, slight misunderstanding. We are using it for the one Pi we have that is not networking booting. All others are networking booting and don't require this.

> I guess I just don't want to merge stuff and then wind up ripping it back
out after the next release given Samuel's hopes and my agreement.

If you find the time and get to it.
