From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: use `pixz -t`
Date: Thu, 29 Sep 2022 01:23:49 +0000
Message-ID: <187817.rc982982974@nixpkgs.nixlore.dev>
In-Reply-To: <187817.rc980500852@nixpkgs.nixlore.dev>
References: <187817@nixpkgs.nixlore.dev> <187817.rc980500852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187817#discussion_r982982974
X-GitHub-Login: fpletz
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

I think we can keep `pixz` for now to solve the issue at hand.
