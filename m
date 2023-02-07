From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwchem: init at 7.0.2
Date: Tue, 07 Feb 2023 06:51:12 +0000
Message-ID: <214930.rc1098239702@nixpkgs.nixlore.dev>
In-Reply-To: <214930.patch.0079d4327586@nixpkgs.nixlore.dev>
References: <214930@nixpkgs.nixlore.dev> <214930.patch.0079d4327586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214930#discussion_r1098239702
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/nwchem/default.nix b/pkgs/applications/science/chemistry/nwchem/default.nix
> @@ -0,0 +1,195 @@
> [...]
> +    libtool
> +    makeWrapper
> +    gfortran
> +  ];
> +  buildInputs = [
> +    tcsh
> +    openssh
> +    which

Should `which` go to `nativeBuildInputs`?
