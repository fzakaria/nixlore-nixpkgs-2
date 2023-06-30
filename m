From: "fdgefgd" <fdgefgd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPTSD commands missing, and `/dev/ipts/0` does not exist when building with surface pro kernel
Date: Fri, 30 Jun 2023 08:12:33 +0000
Message-ID: <240612.c1614295646@nixpkgs.nixlore.dev>
In-Reply-To: <240612@nixpkgs.nixlore.dev>
References: <240612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240612#issuecomment-1614295646
X-GitHub-Login: fdgefgd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your response. I have added `pkgs.iptsd` to `systemd.packages` and `services.udev.packages`, but the same error still persists. I have not gotten any response from nixos-hardware. The `iptsd-find-hidraw` and other commands are also unavailable when I install through other means (nix-env), suggesting that there is something afoot causing it to not function. Can you please help me fix this error?
