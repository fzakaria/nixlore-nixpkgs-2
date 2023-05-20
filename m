From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU Firefox Wayland [GFX1-]: No GPUs detected via PCI [GFX1-]: glxtest: process failed (received signal 11)
Date: Sat, 20 May 2023 13:19:29 +0000
Message-ID: <202454.c1555910638@nixpkgs.nixlore.dev>
In-Reply-To: <202454@nixpkgs.nixlore.dev>
References: <202454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202454#issuecomment-1555910638
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently https://github.com/NVIDIA/egl-wayland/pull/74 fixes this issue. I've tried overriding that package, but it results in rebuilding some really basic things like gtk and my `/tmp` isn't large enough to hold all of that (and the build will probably take days anyway).

Upstream doesn't seem keen on releasing anything, can we patch this downstream for the time being? @hedning is the maintainer for it, but seems inactive these days.

Maybe one of @erictapen or @jonringer know if this is an acceptable fix?
