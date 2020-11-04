From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.09] Add ghc8102BinaryMinimal to stay within hydra limits on aarch64
Date: Wed, 04 Nov 2020 17:37:27 +0000
Message-ID: <102504.c721873966@nixpkgs.nixlore.dev>
In-Reply-To: <102504@nixpkgs.nixlore.dev>
References: <102504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102504#issuecomment-721873966
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem here is that we utilize `cache.nixos.org` to distribute all build dependencies to the builders, so we do need to upload all the build products.
