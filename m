From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.signify: init at 0.3.0
Date: Fri, 05 Mar 2021 18:15:25 +0000
Message-ID: <114054.rc588548506@nixpkgs.nixlore.dev>
In-Reply-To: <114054.patch.9033b0a9316f@nixpkgs.nixlore.dev>
References: <114054@nixpkgs.nixlore.dev> <114054.patch.9033b0a9316f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114054#discussion_r588548506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/certvalidator/default.nix b/pkgs/development/python-modules/certvalidator/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-yVF7t4FuU3C9fDg67JeM7LWZZh/mv5F4EKmjlO4AuBY=";
> +  };
> +
> +  propagatedBuildInputs = [ asn1crypto oscrypto ];
> +
> +  checkInputs = [ cacert ];
> +  setuptoolsCheckPhase = ''

```suggestion
  checkPhase = ''
```
