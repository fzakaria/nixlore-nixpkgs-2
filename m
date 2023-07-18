From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 11:06:43 +0000
Message-ID: <243995.rc1266614692@nixpkgs.nixlore.dev>
In-Reply-To: <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266614692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
> @@ -0,0 +1,87 @@
> [...]
> +      };
> +      description = ''
> +        Specify transfers as a set of the names of the transfer files as the
> +        key and the configuration as its value. The configuration can use all
> +        upstream options. See <link
> +        xlink:href="https://www.freedesktop.org/software/systemd/man/sysupdate.d.html#"/>
> +        for all available options.
> +      '';

This should be mdDoc
