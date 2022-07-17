From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taxi: add tests and remove application/backends
Date: Sun, 17 Jul 2022 21:23:12 +0000
Message-ID: <181889.rc922897237@nixpkgs.nixlore.dev>
In-Reply-To: <181889.patch.f5148df5a65b@nixpkgs.nixlore.dev>
References: <181889@nixpkgs.nixlore.dev> <181889.patch.f5148df5a65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181889#discussion_r922897237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -1,32 +1,34 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-iIy3odDX3QzVG80AFp81m8AYKES4JjlDp49GGpuIHLI=";
>    };
>  
> -  # No tests in pypy package
> -  doCheck = false;
> +  checkInputs = [ pytest freezegun ];
> +  checkPhase = "pytest";

```suggestion
```
