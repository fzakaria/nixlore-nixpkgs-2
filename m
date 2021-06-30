From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.kak-idris: init at 2020-12-29
Date: Wed, 30 Jun 2021 00:49:18 +0000
Message-ID: <108409.r695606463@nixpkgs.nixlore.dev>
In-Reply-To: <108409@nixpkgs.nixlore.dev>
References: <108409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108409#pullrequestreview-695606463
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, there seems to be a file `pkgs/applications/editors/kakoune/plugins/generated.nix` containing such information, and it's made from a sibling `kakoune-plugin-names` file; the comment in `default.nix` implies that you can add the `patchPhase` via `overrides.nix`, as is done for several other packages.

Could this be adapted to use that model?
