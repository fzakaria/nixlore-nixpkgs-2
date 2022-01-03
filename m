From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.3.x resulting in flickering on Intel GPUs
Date: Mon, 03 Jan 2022 21:22:05 +0000
Message-ID: <153377.c1004367784@nixpkgs.nixlore.dev>
In-Reply-To: <153377@nixpkgs.nixlore.dev>
References: <153377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153377#issuecomment-1004367784
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the bug report this seems to affect at least Blender as well. Anyway, we can leave this issue open for a while (in case it helps users to figure this out) but I don't think there's anything actionable for Nixpkgs (it's an upstream bug and we simply have to wait until a fix is released via a new version).

It looks like the patch from https://gitlab.freedesktop.org/mesa/mesa/-/issues/5731#note_1205469 should be submitted formally via a PR so that it might get included in Mesa 21.3.4.
