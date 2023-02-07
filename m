From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fill pkg-configPackages using a script
Date: Tue, 07 Feb 2023 12:23:17 +0000
Message-ID: <212290.c1420687904@nixpkgs.nixlore.dev>
In-Reply-To: <212290@nixpkgs.nixlore.dev>
References: <212290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212290#issuecomment-1420687904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as the data does not to be polished up

For now not but over time we surely need to move/remove entries because the actual files might change.

> # nix-index ...
> nix-locate -r 'lib/pkgconfig/.*.pc$'

We should searczh for any .pc$ file to find misplaced ones.

> I'll also note that we may want to switch to a json as the primary data source

If we would use yaml, we could work with anchors for duplicated data.
