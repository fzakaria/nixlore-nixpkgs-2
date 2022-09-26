From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: use `pixz -t`
Date: Mon, 26 Sep 2022 21:02:22 +0000
Message-ID: <187817.rc980500852@nixpkgs.nixlore.dev>
In-Reply-To: <187817.patch.ac18c55b5698@nixpkgs.nixlore.dev>
References: <187817@nixpkgs.nixlore.dev> <187817.patch.ac18c55b5698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187817#discussion_r980500852
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
> @@ -22,7 +22,7 @@
>    # Extra tar arguments
>  , extraArgs ? ""
>    # Command used for compression
> -, compressCommand ? "pixz"
> +, compressCommand ? "pixz -t"

why aren't we just using `xz -T0`?
