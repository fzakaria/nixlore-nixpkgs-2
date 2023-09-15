From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.7.3 -> 3.8.0
Date: Fri, 15 Sep 2023 14:07:39 +0000
Message-ID: <255300.rc1327339604@nixpkgs.nixlore.dev>
In-Reply-To: <255300.patch.d7ef011d0c8a@nixpkgs.nixlore.dev>
References: <255300@nixpkgs.nixlore.dev> <255300.patch.d7ef011d0c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255300#discussion_r1327339604
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
> @@ -2,25 +2,25 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-nUeygUZdtDyYGW3hZdxBHSUxYILJcHoIIYRpoxkAlI4=";
>    };
>  
> -  vendorHash = "sha256-8IaE+vhVZkc9QDR6+/3eOSsuf3SYF2upNcCifbqtx14=";
> +  vendorHash = "sha256-/fh6pQ7u1icIYGM4gJHXyDNQlAbLnVluw5icovBMZ5k=";
>  
>    ldflags = [ "-s" "-w" ];

```suggestion
  ldflags = [ "-s" "-w" "-X github.com/getsops/sops/v3/version.Version=${version}" ];
```
