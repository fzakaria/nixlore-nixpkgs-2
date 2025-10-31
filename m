From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Fri, 31 Oct 2025 17:57:06 +0000
Message-ID: <213263.c3474205198@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-3474205198
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the latter supports the [Star G430](https://www.xp-pen.com/download/star-g430.html) and [Deco 01 V2](https://www.xp-pen.com/download/deco-01-v2.html), so we can drop two the device-specific packages?

Yes, that would be the next step.

I was planning to do it after the release, because it could be considered a breaking change, as some logic that is in the device-specific packages are not in `xppen_3`/`xppen_4`, but it is in the NixOS module that you enable with `programs.xppen.enable = true;`.

Also updating `xppen_4` (and maybe `xppen_3`) would be nice before unifying, as `xp-pen-g430-driver` was updated a month ago (to a version 1, isn't the lowest verison 3?).

Anyone feel free to start working them now :)
