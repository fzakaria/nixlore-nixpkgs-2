From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] skytemple: init at 1.2.3
Date: Sun, 30 May 2021 17:13:23 +0000
Message-ID: <124977.rc642103914@nixpkgs.nixlore.dev>
In-Reply-To: <124977.patch.4d1125e8a8cd@nixpkgs.nixlore.dev>
References: <124977@nixpkgs.nixlore.dev> <124977.patch.4d1125e8a8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977#discussion_r642103914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ crcmod ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/RoadrunnerWMC/ndspy";
> +    description = "A Python library for many Nintendo DS file formats";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
