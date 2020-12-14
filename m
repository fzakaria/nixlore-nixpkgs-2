From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.8-pyOpenSSL-20.0.0 (and thus `azure-cli`)fails to build on nixos-unstable-small
Date: Mon, 14 Dec 2020 11:21:29 +0000
Message-ID: <106863.c744374085@nixpkgs.nixlore.dev>
In-Reply-To: <106863@nixpkgs.nixlore.dev>
References: <106863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106863#issuecomment-744374085
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's probably due to an override in `pkgs/tools/admin/azure-cli/python-packages.nix`. The "actual" `python3.pkgs.pyopenssl` builds.
