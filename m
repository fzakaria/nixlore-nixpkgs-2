From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia failed to build for linux-5.10.11
Date: Fri, 05 Feb 2021 01:17:50 +0000
Message-ID: <111727.c773713607@nixpkgs.nixlore.dev>
In-Reply-To: <111727@nixpkgs.nixlore.dev>
References: <111727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111727#issuecomment-773713607
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mudrii the fix was just to point `boot.kernelPackages` at the `linuxPackages_latest` from `nixpkgs/master`. See here: https://github.com/DieracDelta/flakes/blob/c49b859198b2cbcfb80b40e878baff44b49d8ca0/hosts/hw/laptop.nix#L58

Thank you @DieracDelta this worked
