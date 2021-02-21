From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize-sops: init at 2.4.0
Date: Sun, 21 Feb 2021 02:22:07 +0000
Message-ID: <113857.rc579737828@nixpkgs.nixlore.dev>
In-Reply-To: <113857.patch.83de5aa31a9b@nixpkgs.nixlore.dev>
References: <113857@nixpkgs.nixlore.dev> <113857.patch.83de5aa31a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113857#discussion_r579737828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/kustomize-sops.nix b/pkgs/development/tools/kustomize/kustomize-sops.nix
> @@ -0,0 +1,36 @@
> [...]
> +    longDescription = ''
> +      KSOPS can be used to decrypt any Kubernetes resource, but is most commonly
> +      used to decrypt encrypted Kubernetes Secrets and ConfigMaps.
> +    '';
> +    homepage = "https://github.com/viaduct-ai/kustomize-sops";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ starcraft66 ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

set by buildGoModule
