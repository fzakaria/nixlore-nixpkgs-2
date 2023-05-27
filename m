From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Sat, 27 May 2023 07:05:52 +0000
Message-ID: <230061.rc1207741361@nixpkgs.nixlore.dev>
In-Reply-To: <230061.patch.a4c6fca3200a@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev> <230061.patch.a4c6fca3200a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1207741361
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X main.version=v${version}"
> +  ];
> +

```suggestion
```
