From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Sun, 28 May 2023 10:25:48 +0000
Message-ID: <233506.rc1208497257@nixpkgs.nixlore.dev>
In-Reply-To: <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1208497257
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "3.2.3";
> +
> +  src = fetchurl {
> +    url = "https://www.mrc-bsu.cam.ac.uk/wp-content/uploads/2018/04/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-oonE2gxKw3H4ATImyF69Cp4d7F3puFiVDkhUy4FLTtg=";
> +  };
> +
> +  nativeBuildInputs = [ ( if stdenv.hostPlatform.is32bit then "" else gcc_multi ) ];

```suggestion
```
