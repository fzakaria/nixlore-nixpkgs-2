From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protozero: 1.6.8 -> 1.7.0
Date: Thu, 11 Jun 2020 09:05:31 +0000
Message-ID: <90122.r428726864@nixpkgs.nixlore.dev>
In-Reply-To: <90122@nixpkgs.nixlore.dev>
References: <90122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90122#pullrequestreview-428726864
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:+1: diff LGTM

ran `nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr 90122` and smoke-tested the resulting `osmium-tool` package:
:heavy_check_mark: `osmium --version` works
:heavy_check_mark: `osmium fileinfo $SOME_PBF_FILE` gives sensible output identical to that of `/nix/store/fllbymc9g945bnlglv9znlqwmk0k0wwp-osmium-tool-1.12.0/bin/osmium` currently included in channel `nixos-unstable`.

Reviewed-by: das-g <das-g@users.noreply.github.com>
