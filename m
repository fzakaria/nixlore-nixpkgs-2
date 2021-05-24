From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:04:36 +0000
Message-ID: <124181.rc638078297@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc637812624@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc637812624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638078297
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapysdrplay/default.nix b/pkgs/applications/radio/soapysdrplay/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "-DSoapySDR_DIR=${soapysdr}/share/cmake/SoapySDR/"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Soapy SDR module for SDRPlay";
> +    homepage = "https://github.com/pothosware/SoapySDRPlay3";
> +    license = licenses.mit;
> +    maintainers = [ pmenke ];

Ok. I updated it according to your suggestion.
