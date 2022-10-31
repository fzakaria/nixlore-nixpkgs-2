From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod: update and drop obsolete
Date: Mon, 31 Oct 2022 20:41:19 +0000
Message-ID: <198818.rc1009852870@nixpkgs.nixlore.dev>
In-Reply-To: <198818.rc1009773572@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev> <198818.rc1009773572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818#discussion_r1009852870
X-GitHub-Login: moni-dz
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

I don't know about that, these renames don't affect how the end-user uses the package and we're purely for the intention of knowing which one to check the version on the website.

And `linux_xanmod` has always been LTS during 22.05 and `linux_xanmod_latest` has always been the latest available.
