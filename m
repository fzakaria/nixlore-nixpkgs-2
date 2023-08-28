From: "marvin-bitterlich" <marvin-bitterlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Mon, 28 Aug 2023 16:07:30 +0000
Message-ID: <249388.c1695958671@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-1695958671
X-GitHub-Login: marvin-bitterlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using

```
hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
```

As part of whats auto generated in `hardware-config.nix` and I am running ext4 not zfs :) I run things as standard as it could get, just with nonfree

I do have to note that the last few restarts did not have this issue, so it might be a thing where the latest updates have changed something, but it was always a fairly intermittent issue to begin with.
