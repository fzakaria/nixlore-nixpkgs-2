From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update win-spice / win-virtio
Date: Fri, 30 Jul 2021 07:21:36 +0000
Message-ID: <131865.rc679708406@nixpkgs.nixlore.dev>
In-Reply-To: <131865.rc679089537@nixpkgs.nixlore.dev>
References: <131865@nixpkgs.nixlore.dev> <131865.rc679089537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131865#discussion_r679708406
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/driver/win-spice/default.nix b/pkgs/applications/virtualization/driver/win-spice/default.nix
> @@ -1,51 +1,59 @@
> [...]
> +  pname = "win-spice";
> +  version = version_qxlwddm;
>  
> -  phases = [ "buildPhase" "installPhase" ];
> +  unpackPhase = ''
> +    runHook preUnpack
> +    runHook postUnpack
> +  '';

Thanks
