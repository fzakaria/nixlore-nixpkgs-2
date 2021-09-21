From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Tue, 21 Sep 2021 15:39:48 +0000
Message-ID: <110930.rc713169144@nixpkgs.nixlore.dev>
In-Reply-To: <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev> <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#discussion_r713169144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ec2-utils/default.nix b/pkgs/tools/virtualization/amazon-ec2-utils/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  # The target installation directories are taken from `amazon-ec2-utils.spec`
> +  # of the source.
> +  installPhase = ''
> +    install -Dm755 ec2-metadata --target-directory $out/bin/
> +
> +    install -Dm755 --target-directory $out/sbin/ ebsnvme-id

NixOS does not use a sbin directory.
