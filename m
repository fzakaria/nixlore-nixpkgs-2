From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GRUB 0.97 on a VPS
Date: Fri, 26 Mar 2021 08:33:29 +0000
Message-ID: <117669.c808037310@nixpkgs.nixlore.dev>
In-Reply-To: <117669@nixpkgs.nixlore.dev>
References: <117669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117669#issuecomment-808037310
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.linuxquestions.org/questions/linux-software-2/solved-grub-install-dev-hdx-does-not-have-any-corresponding-bios-drive-error-401582/ you might try passing `--recheck` to when grub is invoked. EDIT: it seems like NixOS already does that.

See also `/boot/grub/device.map` how your devices are mapped.
