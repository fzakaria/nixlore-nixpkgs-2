From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 16:44:10 +0000
Message-ID: <158486.c1160658762@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1160658762
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `singularity = singularity-legacy;` is going to be placed inside `pkgs/top-level/aliases.nix` (https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901014454), nixpkgs-review and OfBorg tests will fail, since the use of aliased attributes are forbidden.

Currently, `singularity = singularity-legacy;` is in `pkgs/top-level/all-packages.nix`.
