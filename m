From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Sat, 27 May 2023 10:11:14 +0000
Message-ID: <230061.rc1207848181@nixpkgs.nixlore.dev>
In-Reply-To: <230061.patch.a4c6fca3200a@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev> <230061.patch.a4c6fca3200a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1207848181
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    "-s" "-w"
> +    "-X main.version=v${version}"
> +  ];
> +
> +
> +  meta = with lib; {
> +    description = "Giving Kubernetes Superpowers to everyone";
> +    homepage = "https://k8sgpt.ai";

```suggestion
    homepage = "https://k8sgpt.ai";
    changelog = "https://github.com/k8sgpt-ai/k8sgpt/releases/tag/v${version}";
```
