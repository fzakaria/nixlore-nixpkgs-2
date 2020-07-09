From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam crashes amdgpu with mesa 20.0.8
Date: Thu, 09 Jul 2020 21:27:56 +0000
Message-ID: <92807.c656359982@nixpkgs.nixlore.dev>
In-Reply-To: <92807@nixpkgs.nixlore.dev>
References: <92807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92807#issuecomment-656359982
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't seem to have this problem for some reason:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.7, NixOS, 20.09pre233323.dc80d7bc4a2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre233323.dc80d7bc4a2"`
 - channels(kira): `"home-manager, nixos-20.03-20.03.2491.6a00eba02a3, nixos-unstable-20.09pre233323.dc80d7bc4a2, nixpkgs-unstable-20.09pre233849.1d801806827, nixpkgs-20.03-20.03.1812.14dd961b8d5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I'm using a Radeon RX 590 with `OpenGL version string: 4.6 (Compatibility Profile) Mesa 20.0.8`
