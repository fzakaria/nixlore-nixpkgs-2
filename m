From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pihole exporter
Date: Sun, 23 May 2021 14:23:05 +0000
Message-ID: <123304.r666273391@nixpkgs.nixlore.dev>
In-Reply-To: <123304@nixpkgs.nixlore.dev>
References: <123304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123304#pullrequestreview-666273391
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `nixos/prometheus: init` it might make sense to say `nixos/prometheus: init pihole-exporter` or similar

Needs a rebase for top-level/all-packages.nix too
