From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow: init at 20130616
Date: Tue, 27 Oct 2020 09:24:58 +0000
Message-ID: <101831.rc512532476@nixpkgs.nixlore.dev>
In-Reply-To: <101831.patch.52366ba8cadb@nixpkgs.nixlore.dev>
References: <101831@nixpkgs.nixlore.dev> <101831.patch.52366ba8cadb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101831#discussion_r512532476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/snow/default.nix b/pkgs/tools/security/snow/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.darkside.com.au/snow/snow-${version}.tar.gz";
> +    sha256 = "0r9q45y55z4i0askkxmxrx0jr1620ypd870vz0hx2a6n9skimdy0";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv snow $out/bin

Maybe think about using install.
