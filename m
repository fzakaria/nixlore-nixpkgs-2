From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python3Packages.torch: fix build with gcc 12
Date: Mon, 06 Feb 2023 09:36:13 +0000
Message-ID: <214887.c1418783696@nixpkgs.nixlore.dev>
In-Reply-To: <214887@nixpkgs.nixlore.dev>
References: <214887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214887#issuecomment-1418783696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, the `x86_64-darwin` failure is weird, as on Hydra it did built before this PR:
https://hydra.nixos.org/job/nixpkgs/staging-next/python310Packages.torch.x86_64-darwin
