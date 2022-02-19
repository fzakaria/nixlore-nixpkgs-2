From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `remarshal` failed to be installed
Date: Sat, 19 Feb 2022 23:03:26 +0000
Message-ID: <159522.c1046120435@nixpkgs.nixlore.dev>
In-Reply-To: <159522@nixpkgs.nixlore.dev>
References: <159522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159522#issuecomment-1046120435
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next evaluation of nixos-unstable should fix it, due to https://github.com/NixOS/nixos-org-configurations/pull/206 having been merged.
It was confirmed that it solves the issue with large gnome isos.

Hydra already has the build for nixos-unstable in its queue, but apparently hydra is quite busy with other things as well. (https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
