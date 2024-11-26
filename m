From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix isoImage.grubTheme = null; logic
Date: Tue, 26 Nov 2024 13:07:52 +0000
Message-ID: <156754.c2500758956@nixpkgs.nixlore.dev>
In-Reply-To: <156754@nixpkgs.nixlore.dev>
References: <156754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156754#issuecomment-2500758956
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installer test ironically doesn't test the ISO. It tests the *procedure* of installing and rebuilding nixos with `nixos-install` / `nixos-generate-config` / `nixos-rebuild` on a variety of storage stacks, but the installation environment is run from a regular NixOS test VM, not the ISO.
