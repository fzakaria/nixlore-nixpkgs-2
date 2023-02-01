From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: cleaned up iconv dependencies of inputs to synthpop
Date: Wed, 01 Feb 2023 21:46:02 +0000
Message-ID: <212539.c1412779199@nixpkgs.nixlore.dev>
In-Reply-To: <212539@nixpkgs.nixlore.dev>
References: <212539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212539#issuecomment-1412779199
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems darwin specific as aarch64-linux builds fine: https://hydra.nixos.org/job/nixpkgs/r-updates/rPackages.synthpop.aarch64-linux. Do you know if this is a problem on x86_64-darwin? There are a handful of other packages that have iconv dependencies on darwin specifically, e.g.,: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix#L502. Perhaps we should add iconv to the general builder for darwin systems instead.
