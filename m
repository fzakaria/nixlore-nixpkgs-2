From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: init 3.3.2, 3.2.4
Date: Mon, 22 May 2023 11:34:52 +0000
Message-ID: <233392.c1557058497@nixpkgs.nixlore.dev>
In-Reply-To: <233392@nixpkgs.nixlore.dev>
References: <233392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233392#issuecomment-1557058497
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All spark packages are "broken" because of EoL openSSL used in Hadoop. `NIXPKGS_ALLOW_INSECURE=1 nix build --impure .#nixosTests.spark -L` succeeds.
