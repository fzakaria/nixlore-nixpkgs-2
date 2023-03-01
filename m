From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioServerWrapper: inherit meta from rstudio
Date: Wed, 01 Mar 2023 18:06:55 +0000
Message-ID: <205122.c1450624663@nixpkgs.nixlore.dev>
In-Reply-To: <205122@nixpkgs.nixlore.dev>
References: <205122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205122#issuecomment-1450624663
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks here like it's using `rserver` too, not the `rstudio-server` script: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/development/rstudio-server/default.nix#L82
