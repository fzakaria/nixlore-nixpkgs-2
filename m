From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config does not generate LUKS entry for btrfs on LVM on LUKS setting
Date: Wed, 19 Feb 2025 11:28:26 +0000
Message-ID: <136755.c2668362413@nixpkgs.nixlore.dev>
In-Reply-To: <136755@nixpkgs.nixlore.dev>
References: <136755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136755#issuecomment-2668362413
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this doesn't have anything to do with btrfs, given that our NixOS test doesn't rely on `nixos-generate-config` for the LVM-on-LUKS setup: https://github.com/NixOS/nixpkgs/blob/cdbb117f978578458278ca1bd96de046c0ce3850/nixos/tests/installer.nix#L1407-L1410
