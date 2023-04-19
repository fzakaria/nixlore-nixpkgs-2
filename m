From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: 0.3.4 -> 0.4.0-devel3
Date: Wed, 19 Apr 2023 08:55:52 +0000
Message-ID: <226852.c1514373644@nixpkgs.nixlore.dev>
In-Reply-To: <226852@nixpkgs.nixlore.dev>
References: <226852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226852#issuecomment-1514373644
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems we should update to `0.4.0-devel3`. I have missed [@akinomyoga's comment below](https://github.com/NixOS/nixpkgs/pull/224617#issuecomment-1501661924).
I'm experiencing some problems with the current `ble.sh 0.3.4` in my environment.

> Oh, so is the `blesh` package switched from 0.4 (devel) to 0.3 ("stable")?
> 
> If it works fine, I have nothing to say, but ble-0.3 doesn't explicitly support NixOS. ble-0.4 is still in the devel state, but it includes many fixes for the nix-shell envrionment including [akinomyoga/ble.sh#169](https://github.com/akinomyoga/ble.sh/issues/169), [akinomyoga/ble.sh#171](https://github.com/akinomyoga/ble.sh/issues/171), [akinomyoga/ble.sh#179](https://github.com/akinomyoga/ble.sh/issues/179), [akinomyoga/ble.sh#300](https://github.com/akinomyoga/ble.sh/issues/300) ([akinomyoga/ble.sh#235](https://github.com/akinomyoga/ble.sh/issues/235) was backported to ble-0.3). But, as far as one doesn't use it inside the nix-shell, maybe there is not so much difference.
> 
> **edit**: The latest tagged version in the ble-0.4 stream is [0.4.0-devel3](https://github.com/akinomyoga/ble.sh/releases/tag/v0.4.0-devel3).
