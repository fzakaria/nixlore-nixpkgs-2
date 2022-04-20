From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.stable: 2.7.0 -> 2.8.0
Date: Wed, 20 Apr 2022 22:50:35 +0000
Message-ID: <169477.c1104529595@nixpkgs.nixlore.dev>
In-Reply-To: <169477@nixpkgs.nixlore.dev>
References: <169477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169477#issuecomment-1104529595
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like some assistance on how to update the file `nixos/modules/installer/tools/nix-fallback-paths.nix`.

The paths are generated and updates from [this](https://github.com/NixOS/nix/blob/master/maintainers/upload-release.pl) messy and hard-coded script. I couldn't figure out how to make it work, so I'd say we should let Eelco handle this and possibly tell us how to use it for the future.
