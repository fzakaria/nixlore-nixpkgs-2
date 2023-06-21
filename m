From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:18:21 +0000
Message-ID: <238777.rc1237268156@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237010200@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237010200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237268156
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm_es/default.nix b/pkgs/os-specific/linux/esdm_es/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A kernel module for esdm entropy gathering";
> +    homepage = "http://www.chronox.de/esdm.html";
> +    license = [ licenses.gpl2Only licenses.bsd2 ];
> +    maintainers = with maintainers; [ orichter thillux ];
> +    platforms = platforms.linux;
> +    outputsToInstall = [ "out" ];

That is correct. The line can be removed. Incorporated it in commit: (https://github.com/NixOS/nixpkgs/pull/238777/commits/8be5b2fe775d868b1c853f97d5f2e744cd219380)
