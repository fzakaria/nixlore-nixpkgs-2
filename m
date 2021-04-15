From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-codegen3: init at 3.0.25
Date: Thu, 15 Apr 2021 17:55:15 +0000
Message-ID: <111930.rc614279141@nixpkgs.nixlore.dev>
In-Reply-To: <111930.rc614220250@nixpkgs.nixlore.dev>
References: <111930@nixpkgs.nixlore.dev> <111930.rc614220250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111930#discussion_r614279141
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/swagger-codegen3/default.nix b/pkgs/tools/networking/swagger-codegen3/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  src = fetchurl {
> +    url = "https://repo1.maven.org/maven2/io/swagger/codegen/v3/${pname}-cli/${version}/${jarfilename}";
> +    sha256 = "1rdz45kmmg60fs7ddnla1xq30nah6s6rd18fqbjbjxng8r92brnd";
> +  };
> +
> +  unpackPhase = ":";

Thanks!!!
