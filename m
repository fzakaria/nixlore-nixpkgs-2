From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.doit: 0.35.0 -> 0.36.0
Date: Fri, 29 Jul 2022 18:26:05 +0000
Message-ID: <183087.rc933523677@nixpkgs.nixlore.dev>
In-Reply-To: <183087.patch.6c611e3e1146@nixpkgs.nixlore.dev>
References: <183087@nixpkgs.nixlore.dev> <183087.patch.6c611e3e1146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183087#discussion_r933523677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configclass/default.nix b/pkgs/development/python-modules/configclass/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-aoDKBuDxJCeXbVwCXhse6FCbDDM30/Xa8p9qRvDkWBk=";
> +  };
> +
> +  buildInputs = [ mergedict ];

This either needs to be nativeBuildInputs or propagatedBuildInputs
