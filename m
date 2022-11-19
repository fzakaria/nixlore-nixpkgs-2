From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 build of NixOS appears to be broken (boots to console and then black screen; green LED flashes twice intermittently)
Date: Sat, 19 Nov 2022 21:48:37 +0000
Message-ID: <191095.c1320976413@nixpkgs.nixlore.dev>
In-Reply-To: <191095@nixpkgs.nixlore.dev>
References: <191095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191095#issuecomment-1320976413
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I was able to boot nixos using the official [uefi image](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.iso_minimal.aarch64-linux) with https://github.com/pftf/RPi4, so the bug is specific to the sd image somehow.
