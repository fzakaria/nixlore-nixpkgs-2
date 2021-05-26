From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Added support to create uboot for orangepi zero2
Date: Wed, 26 May 2021 00:07:49 +0000
Message-ID: <124440.r668496275@nixpkgs.nixlore.dev>
In-Reply-To: <124440@nixpkgs.nixlore.dev>
References: <124440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124440#pullrequestreview-668496275
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We'll neeed three ~~PRs~~ **commits**:

 - armTrustedFirmware*: 2.4 -> 2.5
 - armTrustedFirmwareAllwinnerH616: init
 - ubootOrangePiZero2: init


Additionally, armTrustedFirmwareAllwinnerH616 is missing from `all-packages.nix`.
