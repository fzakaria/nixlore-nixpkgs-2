From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: ignore haskellPackages.hs-mesos
Date: Tue, 08 Feb 2022 18:29:37 +0000
Message-ID: <158656.c1032930774@nixpkgs.nixlore.dev>
In-Reply-To: <158656@nixpkgs.nixlore.dev>
References: <158656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158656#issuecomment-1032930774
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the end goal (nixos-search) it would be nice to do this for 21.11 and 21.05 as well. For 21.11 it's enough to backport this change, but for 21.05 it seems like we have a similar situation with `webkitgtk3` which has many reverse dependencies, so it's going to be ugly...
