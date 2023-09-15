From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.7.3 -> 3.8.0
Date: Fri, 15 Sep 2023 14:09:25 +0000
Message-ID: <255300.rc1327341937@nixpkgs.nixlore.dev>
In-Reply-To: <255300.patch.d7ef011d0c8a@nixpkgs.nixlore.dev>
References: <255300@nixpkgs.nixlore.dev> <255300.patch.d7ef011d0c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255300#discussion_r1327341937
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -2,25 +2,25 @@
> [...]
>      repo = pname;
> -    sha256 = "sha256-wN1ksLwD4G+fUhvCe+jahh1PojPk6L6tnx1rsc7dz+M=";
> +    rev = "v${version}";
> +    hash = "sha256-nUeygUZdtDyYGW3hZdxBHSUxYILJcHoIIYRpoxkAlI4=";
>    };
>  
> -  vendorHash = "sha256-8IaE+vhVZkc9QDR6+/3eOSsuf3SYF2upNcCifbqtx14=";
> +  vendorHash = "sha256-/fh6pQ7u1icIYGM4gJHXyDNQlAbLnVluw5icovBMZ5k=";

```suggestion
  subPackages = [ "cmd/sops" ];
```
