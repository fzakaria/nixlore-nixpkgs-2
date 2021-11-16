From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: make SDK 6.0 default
Date: Tue, 16 Nov 2021 15:38:04 +0000
Message-ID: <145180.rc750400596@nixpkgs.nixlore.dev>
In-Reply-To: <145180.patch.2bcc4707e86f@nixpkgs.nixlore.dev>
References: <145180@nixpkgs.nixlore.dev> <145180.patch.2bcc4707e86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145180#discussion_r750400596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/print-hashes.sh b/pkgs/development/compilers/dotnet/print-hashes.sh
> @@ -0,0 +1,69 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl

Missing gnused and gnugrep.
