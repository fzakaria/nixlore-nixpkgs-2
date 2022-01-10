From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoTarball: make it work with sandbox
Date: Mon, 10 Jan 2022 09:45:11 +0000
Message-ID: <154030.c1008697387@nixpkgs.nixlore.dev>
In-Reply-To: <154030@nixpkgs.nixlore.dev>
References: <154030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154030#issuecomment-1008697387
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you on Darwin by any chance?

No, I’m on Arch Linux, where `/bin/sh` is a symlink to the relative path `bash` (so `/bin/bash`), and `/bin` is a symlink to `/usr/bin`. (For this one, I’m not sure ... from the top of my head, on the system where it doesn’t work I thought it was a symlink to the _absolute_ path `/usr/bin`, but I’m now on the system where it worked fine already, which is _also_ Arch Linux, and here it’s a symlink to the relative path `usr/bin` for sure. I’ll double check what the symlink is on my other system, that might explain the difference actually.)

> but it's possible there's a deeper fix

Yeah it also feels more like a workaround to me than a proper fix :confused:
