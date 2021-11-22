From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pktd: init at 1.4.0, packetcrytp: init at 0.4.4
Date: Mon, 22 Nov 2021 15:20:03 +0000
Message-ID: <142653.rc754378853@nixpkgs.nixlore.dev>
In-Reply-To: <142653.patch.8dcb3ba96595@nixpkgs.nixlore.dev>
References: <142653@nixpkgs.nixlore.dev> <142653.patch.8dcb3ba96595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142653#discussion_r754378853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/packetcrypt/default.nix b/pkgs/applications/blockchains/packetcrypt/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = "${pname}_rs";
> +    rev = "${pname}-v${version}";
> +    hash = "sha256-mfFqha8Z+xC6FW5w9z+EC1f9ZvV6XADUW7XOU1i1p+8=";
> +  };
> +
> +  cargoSha256 = "sha256-gLgh5rgEL480EGnn6lsfsfeHKm23LugZcuT26kNv1ss=";
> +
> +  meta = with lib; src.meta // {

Please set homepage explicitly so that it can be easily visited.
