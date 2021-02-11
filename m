From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages are still built against zfsStable when boot.zfs.enableUnstable
Date: Thu, 11 Feb 2021 20:10:21 +0000
Message-ID: <109031.c777758237@nixpkgs.nixlore.dev>
In-Reply-To: <109031@nixpkgs.nixlore.dev>
References: <109031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109031#issuecomment-777758237
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really like to get this tightened up so there is no question what ZFS versions are being used by different tools on my system. The overlay sounds like a good solution.

I'm trying to help track down a pretty severe bug with OpenZFS 2.0 (https://github.com/openzfs/zfs/issues/10697) as I am running with `zfsUnstable` in NixOS 20.09. Having additional uncertainty about ZFS versions feels like the exact thing I'm trying to sidestep by running NixOS in the first place.
