From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-controller-tools: init at 0.6.2
Date: Thu, 21 Oct 2021 21:30:05 +0000
Message-ID: <135614.rc734059836@nixpkgs.nixlore.dev>
In-Reply-To: <135614.patch.dadefa18fe81@nixpkgs.nixlore.dev>
References: <135614@nixpkgs.nixlore.dev> <135614.patch.dadefa18fe81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135614#discussion_r734059836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubernetes-controller-tools/default.nix b/pkgs/development/tools/kubernetes-controller-tools/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tools to use with the Kubernetes controller-runtime libraries";
> +    homepage = "https://github.com/kubernetes-sigs/controller-tools";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ michojel ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
that is the default
