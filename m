From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] cachix: 1.1 -> 1.3.1
Date: Thu, 16 Mar 2023 11:36:23 +0000
Message-ID: <221167.c1471791261@nixpkgs.nixlore.dev>
In-Reply-To: <221167@nixpkgs.nixlore.dev>
References: <221167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221167#issuecomment-1471791261
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the newly added dependencies won't build on `*-darwin`, at least on Hydra, repeatedly.  https://hydra.nixos.org/eval/1792063?filter=cachix

Note that the x86 variant is a channel blocker for `nixpkgs-22.11-darwin`.
