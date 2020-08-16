From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package install command given by nixos.org doesn't work.
Date: Sun, 16 Aug 2020 15:51:24 +0000
Message-ID: <95435.c674543231@nixpkgs.nixlore.dev>
In-Reply-To: <95435@nixpkgs.nixlore.dev>
References: <95435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95435#issuecomment-674543231
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we have the concept of channels and depending on how you install Nix, you have a different default channel. Installing solely the Nix package manager gives you `nixpkgs` pointing to `nixpkgs-unstable` whereas if you use NixOS you get `nixos` pointing to `nixos-YY-MM`.
