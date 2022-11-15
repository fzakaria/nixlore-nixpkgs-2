From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timeloop: init at unstable-2022-10-28 and accelergy: init at unstable-2022-05-03
Date: Tue, 15 Nov 2022 23:41:16 +0000
Message-ID: <199078.rc1023363220@nixpkgs.nixlore.dev>
In-Reply-To: <199078.patch.d3153abe7d4c@nixpkgs.nixlore.dev>
References: <199078@nixpkgs.nixlore.dev> <199078.patch.d3153abe7d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199078#discussion_r1023363220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/computer-architecture/accelergy/default.nix b/pkgs/applications/science/computer-architecture/accelergy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    pyfiglet
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    description = "An architecture-level energy/area estimator for accelerator designs";
> +    license = licenses.mit;
> +    homepage = "http://accelergy.mit.edu";

```suggestion
    homepage = "https://accelergy.mit.edu/";
```
