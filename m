From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtsvg fails to build on x86_64-darwin [21.11]
Date: Thu, 06 Jan 2022 09:11:50 +0000
Message-ID: <152902.c1006398090@nixpkgs.nixlore.dev>
In-Reply-To: <152902@nixpkgs.nixlore.dev>
References: <152902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152902#issuecomment-1006398090
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this happens without GHC's involvement as well, it seems to strengthen the theory that this is indeed caused by ZFS corruption on the darwin builders (and "limited" to the `mac*-guest` machines), see also [this message](https://matrix.to/#/!RROtHmAaQIkiJzJZZE:nixos.org/$TciVRNZusHKMptkeRXRK9ZBnIicIvL0PSeMd9ehWaDQ?via=nixos.org&via=matrix.org&via=nixos.dev).
