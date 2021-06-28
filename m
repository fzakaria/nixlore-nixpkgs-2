From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Mon, 28 Jun 2021 09:16:10 +0000
Message-ID: <125380.c869518756@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-869518756
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be related to the hydra machine building the squashfs. Looking at zd1211fw again:

* for 20.09 on 17a455c, 25fe709c.packethost.net [produced](https://hydra.nixos.org/build/144950698/nixlog/18) 1980
* for 20.09 on 6867200, 25fe709c.packethost.net [produced](https://hydra.nixos.org/build/145497290/nixlog/22) 1970
* for 20.09 on 1fbbf2e, a1034eb9.packethost.net [produced](https://hydra.nixos.org/build/146543600/nixlog/22) 1980
* for 20.09 on 59b8d9c, ike.ewi.tudelft.nl [produced](https://hydra.nixos.org/build/146574085/nixlog/92) 1970
