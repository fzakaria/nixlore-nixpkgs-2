From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: Patch op-ssh-sign to work
Date: Thu, 20 Oct 2022 15:21:03 +0000
Message-ID: <193454.c1285732102@nixpkgs.nixlore.dev>
In-Reply-To: <193454@nixpkgs.nixlore.dev>
References: <193454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193454#issuecomment-1285732102
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm talking about `NIXOS_OZONE_WL`, which is helpful if you're running 1p on Wayland and have fractional scaling. I've been relying on it for a while.

https://github.com/NixOS/nixpkgs/blob/c44d41af6a77b61fd627f6386e018c8ec2c99d16/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix#L92

Is this the change you would need? Then I will do the PR for it. Don't use Wayland, so can't reproduce myself.
