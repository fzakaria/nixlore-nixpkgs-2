From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia-{sqv,sqop}: init at {1.1.0,0.28.0}
Date: Tue, 27 Jun 2023 12:44:50 +0000
Message-ID: <240076.rc1243675260@nixpkgs.nixlore.dev>
In-Reply-To: <240076.rc1243497828@nixpkgs.nixlore.dev>
References: <240076@nixpkgs.nixlore.dev> <240076.rc1243497828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240076#discussion_r1243675260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia-sqv/default.nix b/pkgs/tools/security/sequoia-sqv/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    nettle
> +  ];
> +
> +  # Install shell completion files
> +  postInstall = ''
> +    make PREFIX=$out install
> +  '';

Thanks for the ideas. Indeed it's correct to do it this way. I ended up finding those shell files and installing them myself.
