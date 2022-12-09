From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Fri, 09 Dec 2022 07:13:44 +0000
Message-ID: <199596.c1343940808@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1343940808
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that an override for the executable path (via a CMake option that then sets a define which is used if present like in your patch) could be upstreamed.

I was thinking about it just today, since usually you'd want it to be the permanent symlink `/run/current-system/sw/bin/syncthingtray` and not the `/nix/store/...` path (to the wrapped executable) that might be removed after a garbage collection.. Let's continue this discussion in https://github.com/Martchus/syncthingtray/pull/167
