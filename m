From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sun, 09 Oct 2022 09:50:19 +0000
Message-ID: <192671.c1272503276@nixpkgs.nixlore.dev>
In-Reply-To: <192671@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#issuecomment-1272503276
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I've applied these patches. I've also changed the default configuration a bit: now it mimics doas and sudo modules more closely by allowing the `wheel` group to do everything by default (like [here](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/security/sudo.nix#L198-L202) and [here](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/security/doas.nix#L237-L242)) and not just when `wheelNeedsPassword` is `false`.
