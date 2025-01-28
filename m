From: "DJManas" <DJManas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flameshot clipboard doesn't work in sway.
Date: Tue, 28 Jan 2025 21:39:14 +0000
Message-ID: <181759.c2620109916@nixpkgs.nixlore.dev>
In-Reply-To: <181759@nixpkgs.nixlore.dev>
References: <181759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181759#issuecomment-2620109916
X-GitHub-Login: DJManas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more issues of flameshot not taking pictures under wayland. In one theme I stated, that installing wl-clipboard package containing wl-paste/wl-copy, solved my issue, but not 100%. There is only one situation, when the flameshot is not taking picture. When I have windows launched under qemu, connected through libvirt to display it. Then I have to save screenshot first, not copy it.

sway 1.10.1
flameshot 12.1.0 wayland flag enabled
Gentoo linux
