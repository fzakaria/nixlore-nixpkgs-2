From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-language-server: init at 1.0.2-next.0
Date: Tue, 06 Dec 2022 08:18:43 +0000
Message-ID: <204524.c1338946377@nixpkgs.nixlore.dev>
In-Reply-To: <204524@nixpkgs.nixlore.dev>
References: <204524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204524#issuecomment-1338946377
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this broke evaluation and is blocking `*-unstable*` channels (all 3): https://hydra.nixos.org/log/ivq96d98h26vk1nmidlrh8135i6zhkbz-nixpkgs-tarball-23.05pre432505.20902ee4d67.drv

On a quick glance, `overrides.nix` keeps referencing stuff removed from `node-packages.nix`.
