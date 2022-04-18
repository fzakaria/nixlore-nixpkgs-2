From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hardware: set enableRedistributableFirmware if enableAllFirmware is set
Date: Mon, 18 Apr 2022 18:58:05 +0000
Message-ID: <163014.c1101661160@nixpkgs.nixlore.dev>
In-Reply-To: <163014@nixpkgs.nixlore.dev>
References: <163014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163014#issuecomment-1101661160
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be easy, in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/all-firmware.nix#L30 you say `default = config.hardware.enableAllFirmware;`
