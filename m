From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 460.73.01 -> 470.57.02
Date: Thu, 22 Jul 2021 20:37:52 +0000
Message-ID: <130664.c885216653@nixpkgs.nixlore.dev>
In-Reply-To: <130664@nixpkgs.nixlore.dev>
References: <130664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130664#issuecomment-885216653
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvngx.dll` and `_nvngx.dll` aren't installed, because the builder only installs libs ending in `.so`.
Those dlls should probably be installed to `$out/lib/wine` according to the nvidia documentation.

steam/lutris may need some additional changes to get features like DLSS working.
