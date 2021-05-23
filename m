From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: validate kresd extraConfig syntax at build time
Date: Sun, 23 May 2021 17:24:41 +0000
Message-ID: <124155.c846596891@nixpkgs.nixlore.dev>
In-Reply-To: <124155@nixpkgs.nixlore.dev>
References: <124155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124155#issuecomment-846596891
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There the configuration file is simple (restricted YAML) and we already have the checks: https://github.com/NixOS/nixpkgs/blob/release-20.09/nixos/modules/services/networking/knot.nix#L13
