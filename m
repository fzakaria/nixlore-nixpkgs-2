From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Sun, 27 Jun 2021 17:43:19 +0000
Message-ID: <125380.c869200798@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-869200798
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> zd1211 is timestamped 1980 for the nixos-unstable iso as well, but is correctly 1970 in nixos-20.09 iso's - even recently-built ones

Hmm:

20.09.4244.47e580e291f has zd1211fs 1970, https://hydra.nixos.org/build/126794772 cached from https://hydra.nixos.org/build/79087510
20.09.4351.1fbbf2eda31 has zd1211fs 1980, https://hydra.nixos.org/build/143505001 cached from https://hydra.nixos.org/build/79087510
20.09.4371.59b8d9cf24e has zd1211fs 1970, https://hydra.nixos.org/build/126794772 cahed from https://hydra.nixos.org/build/79087510
21.05.1205.b72bde7c4a1 has zd1211fs 1980, https://hydra.nixos.org/build/126794772 cached from https://hydra.nixos.org/build/79087510

so.. cached from the same build, but different dates on different builds. Perhaps depending on which hydra slave the squashfs image was built?
