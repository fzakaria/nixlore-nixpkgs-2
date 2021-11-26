From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Fri, 26 Nov 2021 18:00:23 +0000
Message-ID: <141076.c980233160@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-980233160
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to change the ownership of `/var/lib/waydroid`, if you suspect that it has been corrupted, you can stop the `waydroid-container.service`, delete `/var/lib/waydroid` and re-run `waydroid init`. If it is still an issue, consider filling a bug on nixpkgs with the following details: the nixpkgs version you are using, your configuration.nix, your GPU configuration and check you are running a Wayland session.
