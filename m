From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Fri, 08 Jan 2021 00:35:06 +0000
Message-ID: <102341.c756472206@nixpkgs.nixlore.dev>
In-Reply-To: <102341@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#issuecomment-756472206
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am looking into building the drivers as modules using the patches from linux-zen. Should I add it to a reasonable few kernels in `pkgs/top-level/all-packages.nix` or have it conditionally include the patch based on the NixOS module being enabled?
