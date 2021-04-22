From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Thu, 22 Apr 2021 16:38:13 +0000
Message-ID: <119904.rc618568189@nixpkgs.nixlore.dev>
In-Reply-To: <119904.rc616867282@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev> <119904.rc616867282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#discussion_r618568189
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +  version = "9.16.0";
> +
> +  src = fetchurl {
> +    url = "https://linbit.com/downloads/drbd/utils/${pname}-${version}.tar.gz";
> +    sha256 = "sha256:0s1dgg4nvvvxzh9qrah3n15b92h38b8m9pa43s14fdjdg11m6wk2";
> +  };
> +
> +  # patches = [ ./pass-force.patch ./fix-glibc-compilation.patch ];

Those are old patches from the drbd derivation. Removed it.
