From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Tue, 29 Aug 2023 15:23:26 +0000
Message-ID: <241518.c1697661799@nixpkgs.nixlore.dev>
In-Reply-To: <241518@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#issuecomment-1697661799
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes the actual issue of `nix profile` not functioning when `use-xdg-base-directories` is enabled and everyone is worried about an imaginary problem of a single part of an env var which has no side effects
