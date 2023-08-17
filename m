From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dysnomia: use supervisor from python3Packages
Date: Thu, 17 Aug 2023 07:26:55 +0000
Message-ID: <248070.r1581954165@nixpkgs.nixlore.dev>
In-Reply-To: <248070@nixpkgs.nixlore.dev>
References: <248070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248070#pullrequestreview-1581954165
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, with `nix-build -E 'with (import <nixpkgs>{}); dysnomia.override { enableSupervisordProgram = true; }' -I nixpkgs=.`

Reviewed-by: natsukium <natsukium@users.noreply.github.com>
