From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels: enable NINTENDO_FF
Date: Mon, 17 Jan 2022 16:07:47 +0000
Message-ID: <155387.c1014695907@nixpkgs.nixlore.dev>
In-Reply-To: <155387@nixpkgs.nixlore.dev>
References: <155387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155387#issuecomment-1014695907
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian doesn't set `CONFIG_HID_NINTENDO` in the first place (checked from [this](url), it's still a release candidate), so there is no force feedback to configure.
Arch Linux instead [enables it](https://github.com/archlinux/svntogit-packages/blob/packages/linux/trunk/config#L7254).
EDIT: Fedora [enables it](https://gitlab.com/cki-project/kernel-ark/-/blob/os-build/redhat/configs/fedora/generic/CONFIG_NINTENDO_FF), too.
