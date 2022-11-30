From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke: init at 1.4.1
Date: Wed, 30 Nov 2022 05:43:58 +0000
Message-ID: <203712.rc1035550392@nixpkgs.nixlore.dev>
In-Reply-To: <203712.patch.1beb3948ae2b@nixpkgs.nixlore.dev>
References: <203712@nixpkgs.nixlore.dev> <203712.patch.1beb3948ae2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203712#discussion_r1035550392
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke/default.nix b/pkgs/applications/networking/cluster/rke/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorHash = "sha256-zV1lrJhzrUAcEk6jYLCFrHcYw3CZart46qXErCTjZyQ=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rancher/rke";
> +    description = "An extremely simple, lightning fast Kubernetes distribution that runs entirely within containers.";
> +    changelog = "https://github.com/rancher/rke/releases/tag/v${version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ urandom ];

```suggestion
    license = licenses.asl20;
    maintainers = with maintainers; [ urandom ];
```
