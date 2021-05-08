From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 USB boot support
Date: Sat, 08 May 2021 19:06:08 +0000
Message-ID: <122130.c835475268@nixpkgs.nixlore.dev>
In-Reply-To: <122130@nixpkgs.nixlore.dev>
References: <122130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122130#issuecomment-835475268
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a Nixpkgs checkout, on an aarch64 machine. (E.g. your raspberry pi)

```
 $ nix-build nixos/release.nix -A sd_image_new_kernel.aarch64-linux
```

If there's not much to build, only assembling the final bits, it won't be as long. It probably will still take a while if it's building on an I/O starved storage media (e.g. SD cards).
