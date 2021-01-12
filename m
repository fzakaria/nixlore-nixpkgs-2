From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Tue, 12 Jan 2021 01:33:12 +0000
Message-ID: <108289.c758333754@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-758333754
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that was removed when separate window manager and desktop environment defaults were deprecated in favour of a single `defaultSession`:
https://github.com/NixOS/nixpkgs/commit/8dc5ff7dcfd1c58c32004ffae25e6d31ed83d86c#diff-adb642202a7cc18b6bf16da112c9d39e95b5b576010cebbc3db2a7402a337066
CC @jtojnar
