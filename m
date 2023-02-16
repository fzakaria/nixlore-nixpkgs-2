From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Thu, 16 Feb 2023 21:07:55 +0000
Message-ID: <140669.rc1109024351@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc779033772@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc779033772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r1109024351
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> +#!/usr/bin/env nix-shell

Will take a look. The current implementation isn't very nice and parts of the script should be refactored anyways.
