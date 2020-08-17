From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 17 Aug 2020 19:06:01 +0000
Message-ID: <89542.c675058761@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-675058761
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny can you try again by running `$(nix-build nixos/tests/gnome3.nix -A driver)/bin/nixos-run-vms` from a checkout of latest master?

I tried with both `master` and the `release-20.03` branch. Opened Nautilus, went to "Other Locations".

The question mark shows `davs://` URLs (and others), and I could successfully connect and list files from there.
