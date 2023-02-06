From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python3Packages.torch: fix build with gcc 12
Date: Mon, 06 Feb 2023 09:18:35 +0000
Message-ID: <214887.c1418758668@nixpkgs.nixlore.dev>
In-Reply-To: <214887@nixpkgs.nixlore.dev>
References: <214887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214887#issuecomment-1418758668
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofBorg build python3.pkgs.torch
(I want to verify aarch64-linux, as the current older gcc won't accept all `-W*` flags.)
