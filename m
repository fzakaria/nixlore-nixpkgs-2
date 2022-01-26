From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Wed, 26 Jan 2022 22:03:36 +0000
Message-ID: <147557.c1022644462@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1022644462
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might not be worth dropping --enable-features=UseOzonePlatform as some older Electron apps probably won't have this set by default.

Sure, that's a possibility, but then again it'd also be surprising if those Electron apps would still work on modern Wayland compositors. They won't work with wlroots 0.15 (https://bugs.chromium.org/p/chromium/issues/detail?id=1279574), other compositors will follow soon, and for such old Ozone/Wayland revisions there could be additional incompatibilities.
