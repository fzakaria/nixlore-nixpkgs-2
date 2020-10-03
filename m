From: "DiegoAlbertoTorres" <DiegoAlbertoTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03: `nixos-rebuild --upgrade`failing due to fontforge-20200314 build failure
Date: Sat, 03 Oct 2020 16:15:24 +0000
Message-ID: <98475.c703127290@nixpkgs.nixlore.dev>
In-Reply-To: <98475@nixpkgs.nixlore.dev>
References: <98475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98475#issuecomment-703127290
X-GitHub-Login: DiegoAlbertoTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, this was caused by the `monoid` font: https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/monoid/default.nix
