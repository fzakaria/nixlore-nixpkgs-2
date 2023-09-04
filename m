From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 10:36:35 +0000
Message-ID: <253113.rc1314755559@nixpkgs.nixlore.dev>
In-Reply-To: <253113.rc1314318183@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.rc1314318183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314755559
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  version = "1.0.80";
> +
> +  src = fetchurl {
> +    url = "https://d2atcrkye2ik4e.cloudfront.net/download/linux/linux_deb_x64/${final.pname}-${final.version}-amd64.deb";
> +    sha256 = "1iyxn9rdv6p8d36swqpxb346arblk00yhv9z2qf6i6r2a4sbrbqh";
> +  };
> +
> +  system = "x86_64-linux";

@eclairevoyant I mentioned earlier in the PR that I was following `skypeforlinux`'s example as another DEB repackage effort.
