From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.4.88-modules (aarch64) fails, blocking nixos-unstable
Date: Wed, 13 Jan 2021 13:09:27 +0000
Message-ID: <109252.c759438074@nixpkgs.nixlore.dev>
In-Reply-To: <109252@nixpkgs.nixlore.dev>
References: <109252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109252#issuecomment-759438074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so I got a bit confused by the Hydra UI as e.g. https://hydra.nixos.org/build/135057055 states "System: x86_64-linux" but the failing build is from an `aarch64-linux` machine (`e2da2215`). I guess this is because we don't have a dedicated channel for AArch64.

You're looking at the `tested` meta-job that combines things from multiple platforms.
