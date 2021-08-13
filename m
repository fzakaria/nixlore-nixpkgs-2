From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] footswitch: init at unstable-2021-03-17
Date: Fri, 13 Aug 2021 15:10:08 +0000
Message-ID: <133691.rc688588040@nixpkgs.nixlore.dev>
In-Reply-To: <133691.patch.b461164ebcf1@nixpkgs.nixlore.dev>
References: <133691@nixpkgs.nixlore.dev> <133691.patch.b461164ebcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133691#discussion_r688588040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/footswitch/default.nix b/pkgs/tools/inputmethods/footswitch/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "aa0b10f00d3e76dac27b55b88c8d44c0c406f7f0";
> +    sha256 = "sha256-SikYiBN7jbH5I1x5wPCF+buwFp1dt35cVxAN6lWkTN0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ hidapi ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
