From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Wed, 28 Apr 2021 15:37:03 +0000
Message-ID: <120526.c828556804@nixpkgs.nixlore.dev>
In-Reply-To: <120526@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#issuecomment-828556804
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Maybe we can come up with a whole list of integrations that use local devices, and then if any of these is used, warn if `DeviceAllow` is empty. It doesn't look like the NixOS module supports H-A downloading modules from pip, so anybody using integrations is either putting the config in nix, or overriding `extraPackages` so I think users of this module will expect to check their configuration if there is a problem. I'm not sure if there is an approachable way to come up with such a list though.~~

Nevermind, there's some components that may or may not use a local device and there's no way to tell which way ahead of time if it uses the GUI config flow.
