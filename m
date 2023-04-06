From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle needs to be rewritten for flakes
Date: Thu, 06 Apr 2023 21:24:08 +0000
Message-ID: <171054.c1499647004@nixpkgs.nixlore.dev>
In-Reply-To: <171054@nixpkgs.nixlore.dev>
References: <171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171054#issuecomment-1499647004
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to report success [with the nix-index approach](https://github.com/edrex/nixcfg/commit/2d7a61395db0e7c0b8832e97a2c3cf060c3d4109). 

Given someone willing to contribute labor, would this be suitable for upstreaming to enable NixOS's command-not-found to work with flakes?

> one would have to pin the prebuilt index and bump it manually?

There are auto-updated references to the latest release in https://github.com/Mic92/nix-index-database/blob/main/packages.nix
