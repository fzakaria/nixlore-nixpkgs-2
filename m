From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 08:57:02 +0000
Message-ID: <132286.c890479440@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890479440
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the sizes of the files `/nix/store/fyx0rpdshfb9np7sb2dqr50rm72xzwkh-alsa-firmware-1.2.1/share/alsa/firmware/usx2yloader/us224.prepad` and `/nix/store/fyx0rpdshfb9np7sb2dqr50rm72xzwkh-alsa-firmware-1.2.1/share/alsa/firmware/usx2yloader/us428.prepad`.

In the cache version, they're 70 and 72 bytes respectively, in the vm version, they're 71 each.
