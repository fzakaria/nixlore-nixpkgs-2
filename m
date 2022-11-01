From: "raindev" <raindev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: keep manually added dirs/devices
Date: Tue, 01 Nov 2022 21:36:59 +0000
Message-ID: <198532.c1299232206@nixpkgs.nixlore.dev>
In-Reply-To: <198532@nixpkgs.nixlore.dev>
References: <198532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198532#issuecomment-1299232206
X-GitHub-Login: raindev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for having a look Naïm. I suppose it would be preferable to have `overrideFolders` and `overrideDevices` both `false` by default. This would allow to avoid the surprising behaviour of manually configured folders & devices disappearing while still allowing to enforce keeping the configured options, including empty. But changing the defaults would be backward incompatible of course.
