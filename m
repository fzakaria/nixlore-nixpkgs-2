From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.3331 -> 1.7.4554
Date: Mon, 22 May 2023 19:52:01 +0000
Message-ID: <219156.rc1200980102@nixpkgs.nixlore.dev>
In-Reply-To: <219156.rc1199166967@nixpkgs.nixlore.dev>
References: <219156@nixpkgs.nixlore.dev> <219156.rc1199166967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219156#discussion_r1200980102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidyaml/default.nix b/pkgs/development/libraries/rapidyaml/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "biojppm";
> +    repo = pname;
> +    fetchSubmodules = true;
> +    rev = "v${version}";
> +    sha256 = "sha256-1/P6Szgng94UU8cPFAtOKMS+EmiwfW/IJl2UTolDU5s=";
> +  };
> +
> +  nativeBuildInputs = [ cmake git ];

Ideally we want to hardcode those values and not rely on git as the git information should normally not be present as it isn't that highly reproducible as the plain source download.
