From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: init at 0.8.3
Date: Wed, 14 Jul 2021 01:39:15 +0000
Message-ID: <130145.rc669218256@nixpkgs.nixlore.dev>
In-Reply-To: <130145.patch.370bbb409a1c@nixpkgs.nixlore.dev>
References: <130145@nixpkgs.nixlore.dev> <130145.patch.370bbb409a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130145#discussion_r669218256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ko/default.nix b/pkgs/development/tools/ko/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-LoOXZY4uF7GSS3Dh/ozCsLJTxgmPmZZuEisJ4ShjCBc=";
> +  };
> +
> +  vendorSha256 = null;
> +  excludedPackages = "test";
> +  nativeBuildInputs = [ git ];

```suggestion
  checkInputs = [ git ];
```
