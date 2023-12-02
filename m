From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-wifi-hotspot: remove TKIP usage in create_ap
Date: Sat, 02 Dec 2023 15:44:41 +0000
Message-ID: <251191.c1837186058@nixpkgs.nixlore.dev>
In-Reply-To: <251191@nixpkgs.nixlore.dev>
References: <251191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251191#issuecomment-1837186058
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251191` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linux-wifi-hotspot
```
linux-wifi-hotspot> building '/nix/store/p05aslisk861xkks609wwi8xmp8z2i7d-linux-wifi-hotspot-4.6.0.drv'
linux-wifi-hotspot> unpacking sources
linux-wifi-hotspot> unpacking source archive /nix/store/7frg7g8qxim5qckdzj8z8d7dadgrh76i-source
linux-wifi-hotspot> source root is source
linux-wifi-hotspot> patching sources
linux-wifi-hotspot> applying patch /nix/store/niz8il406j5nvrxfl38ijxivrl7zlxxc-32fdb2bf2d3a34847270598682dec57cc3caf424.patch
linux-wifi-hotspot> patching file src/scripts/create_ap
linux-wifi-hotspot> Reversed (or previously applied) patch detected!  Assume -R? [n] 
linux-wifi-hotspot> Apply anyway? [n] 
linux-wifi-hotspot> Skipping patch.
linux-wifi-hotspot> 1 out of 1 hunk ignored -- saving rejects to file src/scripts/create_ap.rej
```
