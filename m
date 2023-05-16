From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qcow2 aarch64 image, vte-aarch64 fails to build
Date: Tue, 16 May 2023 07:09:39 +0000
Message-ID: <232138.c1549110663@nixpkgs.nixlore.dev>
In-Reply-To: <232138@nixpkgs.nixlore.dev>
References: <232138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232138#issuecomment-1549110663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vte seems fine on non-cross: https://hydra.nixos.org/job/nixos/release-22.11/nixpkgs.vte.aarch64-linux

I suspect that unstable/23.05 might've resolved this thanks to cleanup around compiler versions and libgcc.
