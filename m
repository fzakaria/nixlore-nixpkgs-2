From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/release.nix: Add `nixos.tests.allDrivers`
Date: Tue, 07 Jun 2022 05:27:34 +0000
Message-ID: <176581.c1148212688@nixpkgs.nixlore.dev>
In-Reply-To: <176581@nixpkgs.nixlore.dev>
References: <176581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176581#issuecomment-1148212688
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra had issues with recursing into `nixos.tests.allDrivers.allDrivers.allDrivers...` and this PR seems to drop that cycle 🎉
