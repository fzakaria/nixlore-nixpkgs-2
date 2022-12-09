From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 09 Dec 2022 20:27:14 +0000
Message-ID: <205351.rc1044819584@nixpkgs.nixlore.dev>
In-Reply-To: <205351.patch.afa79fafe074@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.patch.afa79fafe074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1044819584
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "7.5"
> +      "8.0"
> +      "8.6"
> +    ];
> +
> +  };
> +
> +  cudaNames = {

```suggestion
  cudaMicroarchitectureNames = {
```
