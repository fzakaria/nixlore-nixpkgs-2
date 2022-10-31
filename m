From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod: update and drop obsolete
Date: Mon, 31 Oct 2022 19:14:26 +0000
Message-ID: <198818.rc1009773572@nixpkgs.nixlore.dev>
In-Reply-To: <198818.patch.0b7786987ae9@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev> <198818.patch.0b7786987ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818#discussion_r1009773572
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -3,28 +3,15 @@
> [...]
> -  };
> -
> -  nextVariant = {
> -    version = "6.0.0";
> -    hash = "sha256-E7T8eHwMKYShv4KWdCbHQmpn+54edJoKdimZY3GFbPU=";
> -    variant = "next";
> -  };
> -

We might want to add an entry to the release notes for this.

Note that we actually changed names twice since 22.05: https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
