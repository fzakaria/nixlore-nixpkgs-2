From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 31 Aug 2022 09:12:04 +0000
Message-ID: <188970.rc959352446@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958832323@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958832323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r959352446
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    fftwSinglePrec
> +    ocl-icd
> +    opencl-headers
> +  ] ++ lib.optional enableCuda cudatoolkit
> +  ;

Run nixfmt on it again, changed.
