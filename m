From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 08:45:09 +0000
Message-ID: <132286.c890477996@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890477996
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grabbed the nar out of a running test VM with `nix-store --dump /nix/store/fyx0rpdshfb9np7sb2dqr50rm72xzwkh-alsa-firmware-1.2.1`.

Here's the diff-of-xxds:
`vimdiff <(xxd fyx0rpdshfb9np7sb2dqr50rm72xzwkh-alsa-firmware-1.2.1.nar-from-vm) <(curl https://cache.nixos.org/nar/1qsqiayqgg7y3pvzrsg1mkxbq2y33mbbwv6wc315b434l9vh002i.nar.xz | unxz - | xxd)`

![image](https://user-images.githubusercontent.com/691552/127764963-8eb7119b-660c-4c4c-bd21-4f9eccc35d64.png)
