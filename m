From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.10.4 -> 8.10.6
Date: Tue, 23 May 2023 20:03:45 +0000
Message-ID: <232718.c1560051292@nixpkgs.nixlore.dev>
In-Reply-To: <232718@nixpkgs.nixlore.dev>
References: <232718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232718#issuecomment-1560051292
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgive me if I do not have the right term here. Could we add an "override" to the package to easily allow someone to use and overlay or something to disable the `NIXOS_OZONE_WL` specifically for this package? Perhaps something like `respect_ozone_wl ? true` at the top?

1password has since stopped opening at all unless I unset the variable. Since I performed my weekly nixpkgs update on my flake.
