From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: init at 3.6.7
Date: Thu, 22 Oct 2020 12:46:08 +0000
Message-ID: <101325.rc510130938@nixpkgs.nixlore.dev>
In-Reply-To: <101325.rc509928031@nixpkgs.nixlore.dev>
References: <101325@nixpkgs.nixlore.dev> <101325.rc509928031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101325#discussion_r510130938
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "lens";
> +  version = "3.6.7";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/lensapp/lens/releases/download/v${version}/Lens-${version}.AppImage";
> +    sha256 = "0var7d31ab6lq2vq6brk2dnhlnhqjp2gdqhygif567cdmcpn4vz8";
> +    name="${pname}-${version}.AppImage";

Fixed this too :+1:
