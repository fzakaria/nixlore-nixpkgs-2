From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 08:00:18 +0000
Message-ID: <179467.r1022888209@nixpkgs.nixlore.dev>
In-Reply-To: <179467@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#pullrequestreview-1022888209
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You've forgot to specify `ldflags` which upstream [adds](https://github.com/fastly/cli/blob/main/.goreleaser.yml#L14-L18). You can take a look at [this](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/admin/boulder/default.nix#L22-L27) or [this](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/trickster/trickster.nix#L22-L37) for the reference.
