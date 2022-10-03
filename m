From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.poetry-core: 1.1.0 -> 1.2.0
Date: Mon, 03 Oct 2022 12:33:25 +0000
Message-ID: <192865.c1265374522@nixpkgs.nixlore.dev>
In-Reply-To: <192865@nixpkgs.nixlore.dev>
References: <192865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192865#issuecomment-1265374522
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to have broken the top-level `pkgs.poetry` executable, which depends on a vendored `poetry2nix`, which is still using poetry 1.1.x and cannot be trivially upgraded to 1.2.0.
