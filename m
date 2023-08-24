From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Thu, 24 Aug 2023 05:22:32 +0000
Message-ID: <249388.c1691021258@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-1691021258
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last line from the screenshot there appears to be the actual kernel message saying that the kernel is telling the hardware to reset. There's not a lot of room for the distro to get in the way of that :thinking:

Have you tried upgrading to kernel 6.4 and/or trying to recreate this issue on another distro that uses kernel 6.1?

Are you enabling `hardware.cpu.intel.updateMicrocode` and `hardware.enableRedistributableFirmware` ?
