From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_3: init at 3.10.0
Date: Tue, 29 Jun 2021 23:46:48 +0000
Message-ID: <128593.rc661035027@nixpkgs.nixlore.dev>
In-Reply-To: <128593.r695587031@nixpkgs.nixlore.dev>
References: <128593@nixpkgs.nixlore.dev> <128593.r695587031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128593#discussion_r661035027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/3.10.0.nix b/pkgs/development/tools/kustomize/3.10.0.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = ''
> +      kustomize lets you customize raw, template-free YAML files for
> +      multiple purposes, leaving the original YAML untouched and usable
> +      as is.
> +    '';
> +    homepage = "https://github.com/kubernetes-sigs/kustomize";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ carlosdagos vdemeester periklis zaninime Chili-Man saschagrunert ];

```suggestion
    maintainers = with maintainers; [ carlosdagos vdemeester zaninime Chili-Man saschagrunert ];
```
