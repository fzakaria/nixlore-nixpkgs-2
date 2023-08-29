From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.debianbts: init at 4.0.1
Date: Tue, 29 Aug 2023 17:33:49 +0000
Message-ID: <252173.rc1309153175@nixpkgs.nixlore.dev>
In-Reply-To: <252173.patch.b1979e6d6683@nixpkgs.nixlore.dev>
References: <252173@nixpkgs.nixlore.dev> <252173.patch.b1979e6d6683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252173#discussion_r1309153175
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimplesoap/default.nix b/pkgs/development/python-modules/pysimplesoap/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  propagatedBuildInputs = [
> +    m2crypto
> +  ];
> +
> +  patches =
> +    let
> +      debianRevision = "5";  # The Debian package revision we get patches from
> +      fetchDebianPatch = { name, hash }: fetchpatch {

does it make sense to make this available to other packages?
