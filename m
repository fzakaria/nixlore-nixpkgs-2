From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saml2aws: 2.28.0 -> 2.30.0
Date: Sun, 30 May 2021 02:22:33 +0000
Message-ID: <124860.rc642007543@nixpkgs.nixlore.dev>
In-Reply-To: <124860.patch.40e5cf488ff9@nixpkgs.nixlore.dev>
References: <124860@nixpkgs.nixlore.dev> <124860.patch.40e5cf488ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124860#discussion_r642007543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
> @@ -2,24 +2,26 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-2t1MytLjAxhVVsWyMYcQZ9c+ox+X2OszG5mLAv8c7xE=";
> +    sha256 = "0plwh7dswf756xy048dqycc2nlpnzk3d1s9m6ypgi77vydryzhj3";
>    };
>  
>    runVend = true;
> -  vendorSha256 = "sha256-8Kox01iyWhv/Fp7jHPeNXxc/K2TT1WPyWFieHZkqLho=";
> +  vendorSha256 = lib.fakeSha256;

Just try to build it once and it tells you the hash.
