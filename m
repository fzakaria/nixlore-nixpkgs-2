From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-manager-ctl: init 1.7.1
Date: Wed, 02 Feb 2022 01:29:37 +0000
Message-ID: <156599.rc797203151@nixpkgs.nixlore.dev>
In-Reply-To: <156599@nixpkgs.nixlore.dev>
References: <156599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156599#discussion_r797203151
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix b/pkgs/applications/networking/cluster/cert-manager-ctl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "jetstack";
> +    repo = "cert-manager";
> +    rev = "v${version}";
> +    sha256 = "0zi3wmjdp0zklyv1q3zcfpqhn0jb1xj03vl0mcpx6mjb7mqzvrmd";
> +  };
> +
> +  vendorSha256 = "sha256-xLjYfnvrfAhtXsQT6+IabAcI+cZozABB3refAbX8jrE=";
> +  runVend = true;

https://github.com/NixOS/nixpkgs/blob/f557203a0468aad924fcfd6ef3216d6497125df5/pkgs/development/go-modules/generic/default.nix#L58

But it also seems to build without `proxyVendor`?
