From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Wed, 26 Jan 2022 22:09:53 +0000
Message-ID: <147557.c1022649270@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1022649270
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, that's a possibility, but then again it'd also be surprising if those Electron apps would still work on modern Wayland compositors. They won't work with wlroots 0.15 (https://bugs.chromium.org/p/chromium/issues/detail?id=1279574), other compositors will follow soon, and for such old Ozone/Wayland revisions there could be additional incompatibilities.

I just tested VS Code and it requires both flags to render with Wayland natively and it seems to work fine without crashing.
