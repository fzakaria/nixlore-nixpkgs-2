From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoc: 0.8.0 -> 0.9.0, patch for wlroots 0.14
Date: Sat, 30 Oct 2021 01:10:22 +0000
Message-ID: <143785.r793522772@nixpkgs.nixlore.dev>
In-Reply-To: <143785@nixpkgs.nixlore.dev>
References: <143785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143785#pullrequestreview-793522772
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Will test this in a bit, but you also need to remove the wlroots override in `pkgs/top-level/all-packages.nix`. With this merged we can also finally remove `development/libraries/wlroots/0.12.nix` as well.
