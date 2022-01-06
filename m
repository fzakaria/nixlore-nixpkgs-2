From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Thu, 06 Jan 2022 13:16:19 +0000
Message-ID: <149532.c1006583585@nixpkgs.nixlore.dev>
In-Reply-To: <149532@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#issuecomment-1006583585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually these were addressed by extending `system.extraDependencies` in `nixos/tests/installer.nix` with the right packages (not _their_ build_ dependencies which happen to show up).   But I haven't looked into what exactly is newly required here and if it might be an undesirable addition instead.
