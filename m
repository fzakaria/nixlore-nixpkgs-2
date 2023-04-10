From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 2022-07-29 -> 0.3.4
Date: Mon, 10 Apr 2023 10:36:52 +0000
Message-ID: <224617.c1501661924@nixpkgs.nixlore.dev>
In-Reply-To: <224617@nixpkgs.nixlore.dev>
References: <224617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224617#issuecomment-1501661924
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, so is the `blesh` package switched from 0.4 (devel) to 0.3 ("stable")?

If it works fine, I have nothing to say, but ble-0.3 doesn't explicitly support NixOS. ble-0.4 is still in the devel state, but it includes many fixes for the nix-shell envrionment including https://github.com/akinomyoga/ble.sh/issues/169, https://github.com/akinomyoga/ble.sh/issues/171, https://github.com/akinomyoga/ble.sh/issues/179, https://github.com/akinomyoga/ble.sh/issues/300 (https://github.com/akinomyoga/ble.sh/issues/235 was backported to ble-0.3). But, as far as one doesn't use it inside the nix-shell, maybe there is not so much difference.

**edit**: The latest tagged version in the ble-0.4 stream is [0.4.0-devel3](https://github.com/akinomyoga/ble.sh/releases/tag/v0.4.0-devel3).
