From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Mon, 31 Jul 2023 00:43:21 +0000
Message-ID: <245677.rc1278649442@nixpkgs.nixlore.dev>
In-Reply-To: <245677.rc1277442304@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.rc1277442304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1278649442
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/linux-gpib/linux-gpib-user/default.nix b/pkgs/applications/science/electronics/linux-gpib/linux-gpib-user/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  configurePhase = ''
> +    ./configure --sysconfdir=$out/etc --prefix=$out
> +  '';
> +
> +  meta = with lib; {
> +    description = "Support package for GPIB (IEEE 488) hardware";
> +    homepage = "https://linux-gpib.sourceforge.io/";
> +    license = licenses.gpl3;

Updated to `gpl2Only` for more consistency with the package documentation.
