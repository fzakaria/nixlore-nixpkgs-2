From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Wed, 30 Oct 2024 10:19:46 +0000
Message-ID: <238416.c2446464016@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-2446464016
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So over the past year the exact behavior has changed week-to-week as I update unstable and upstream packages change.

Currently:
* I am on nixpkgs-unstable from a day or two ago,
* running nvidia proprietary drivers `565.57.01-6.6.58` (aka `boot.kernelPackages.nvidiaPackages.beta`),
* running pure wayland,
* running `element-desktop --use-gl=desktop`,
* *not* overriding the electron version of element-desktop (i.e., I'm running plain `pkgs.element-desktop`) 
* and `NIXOS_OZONE_WL` unset

element-desktop is running fine. No flickering, no missing screen, etc. Just works
