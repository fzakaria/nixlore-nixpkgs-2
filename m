From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting xdg.portal.gtkUsePortal=true causes a significant delay when starting a GNOME session
Date: Sat, 20 Nov 2021 09:08:10 +0000
Message-ID: <135898.c974619794@nixpkgs.nixlore.dev>
In-Reply-To: <135898@nixpkgs.nixlore.dev>
References: <135898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135898#issuecomment-974619794
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had similar issue on sway: https://github.com/swaywm/sway/issues/6587

added overlay for git xdg-desktop-portal: https://github.com/ivankovnatsky/nixos-config/blob/main/overlays/xdg-desktop-portal.nix

I see that this PR fixes it: https://github.com/NixOS/nixpkgs/pull/145619/files -- already landed in `nixos-unstable`.
