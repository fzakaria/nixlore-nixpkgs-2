From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/all-hardware.nix: add reset-raspberry for USB on RPi 4
Date: Sun, 31 Oct 2021 20:41:47 +0000
Message-ID: <143885.c955788162@nixpkgs.nixlore.dev>
In-Reply-To: <143885@nixpkgs.nixlore.dev>
References: <143885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143885#issuecomment-955788162
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the name of thing: well, it seems like the sole purpose of the module at the moment is to trigger USB chip firmware load, so I guess it's fine under this category. Alternatively, I guess we could call it "platform driver"?

The kernel calls them [reset controllers](https://github.com/torvalds/linux/blob/75fcbd38608c3ce9f4dc784f2ac8916add64c9a8/drivers/reset/Kconfig#L6).
