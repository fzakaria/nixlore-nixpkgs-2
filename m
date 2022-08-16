From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix pyspnego
Date: Tue, 16 Aug 2022 13:26:42 +0000
Message-ID: <186903.rc946776656@nixpkgs.nixlore.dev>
In-Reply-To: <186903.patch.40ac33d2a4d6@nixpkgs.nixlore.dev>
References: <186903@nixpkgs.nixlore.dev> <186903.patch.40ac33d2a4d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903#discussion_r946776656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykrb5/default.nix b/pkgs/development/python-modules/pykrb5/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nativeBuildInputs = [ krb5Full ]; # for krb5-config
> +
> +  buildInputs = [ cython ];
> +  checkInputs = [ pytestCheckHook k5test which ];
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Kerberos API bindings for Python";

homepage should be set
