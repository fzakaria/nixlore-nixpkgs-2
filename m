From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunnyfetch: init at unstable-2021-05-24
Date: Sun, 30 May 2021 17:04:23 +0000
Message-ID: <124872.rc642102951@nixpkgs.nixlore.dev>
In-Reply-To: <124872.patch.0885a2d40fe1@nixpkgs.nixlore.dev>
References: <124872@nixpkgs.nixlore.dev> <124872.patch.0885a2d40fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124872#discussion_r642102951
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = "7bcc45fb590b37f410e60af893e679eb0729ecb1";
> +    sha256 = "1lgqrwmxdxd1d99rr0akydfwcsbcmz75fkbq9zrl842rksnp5q3r";
> +  };
> +
> +  vendorSha256 = "1vv69y0x06kn99lw995sbkb7vgd0yb18flkr2ml8ss7q2yvz37vi";
> +
> +  doCheck = false;

Can you leave a comment about why tests are disabled? (e.g. no tests in upstream)
