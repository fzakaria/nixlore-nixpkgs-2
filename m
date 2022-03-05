From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tubular: init at 2022.2.1
Date: Sat, 05 Mar 2022 22:40:23 +0000
Message-ID: <161538.rc820155110@nixpkgs.nixlore.dev>
In-Reply-To: <161538.patch.19ee5768a67d@nixpkgs.nixlore.dev>
References: <161538@nixpkgs.nixlore.dev> <161538.patch.19ee5768a67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161538#discussion_r820155110
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tubular/default.nix b/pkgs/tools/networking/tubular/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  vendorSha256 = null;
> +
> +  postInstall = ''
> +    rm -f $out/bin/example
> +  '';
> +
> +  # check fails
> +  doCheck = false;

Why though?
