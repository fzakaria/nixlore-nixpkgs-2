From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:18:08 +0000
Message-ID: <238777.rc1237267822@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237009173@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237009173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237267822
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    mkdir -p $out/addon/linux_esdm_es
> +    cp -r ../addon/linux_esdm_es/*.patch $out/addon/linux_esdm_es/
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.chronox.de/esdm.html";
> +    description = "Entropy Source and DRNG Manager in user space";
> +    license = [ lib.licenses.gpl2Only lib.licenses.bsd3 ];

I changed it according to your suggestion in commit: (https://github.com/NixOS/nixpkgs/pull/238777/commits/8be5b2fe775d868b1c853f97d5f2e744cd219380)
