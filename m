From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ignite: init at 0.9.0
Date: Thu, 22 Apr 2021 02:47:37 +0000
Message-ID: <119261.rc618042987@nixpkgs.nixlore.dev>
In-Reply-To: <119261.patch.387665f6161c@nixpkgs.nixlore.dev>
References: <119261@nixpkgs.nixlore.dev> <119261.patch.387665f6161c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119261#discussion_r618042987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ignite/default.nix b/pkgs/applications/virtualization/ignite/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    {
> +      description = "Ignite a Firecracker microVM";
> +      homepage = "https://github.com/weaveworks/ignite";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ tfmoraes ];
> +    };
> +
> +}

```suggestion
  meta = with lib; {
    description = "Ignite a Firecracker microVM";
    homepage = "https://github.com/weaveworks/ignite";
    license = licenses.asl20;
    maintainers = with maintainers; [ tfmoraes ];
  };
}
```
