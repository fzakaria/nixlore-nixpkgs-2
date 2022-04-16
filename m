From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ydict: init at 2.2.0
Date: Sat, 16 Apr 2022 01:03:04 +0000
Message-ID: <168771.rc851567460@nixpkgs.nixlore.dev>
In-Reply-To: <168771.patch.11e2a04e8ad6@nixpkgs.nixlore.dev>
References: <168771@nixpkgs.nixlore.dev> <168771.patch.11e2a04e8ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168771#discussion_r851567460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ydict/default.nix b/pkgs/applications/misc/ydict/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256-zhjsXZsRk0UNijjqjGjZh4TiPxAM5p+ic3JMx2wrPeY=";
> +  };
> +
> +  vendorSha256 = "sha256-O6czDfKD18rGVMIZv6II09oQu1w0ijQRuZRGt2gj9Cs=";
> +
> +  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
> +
> +  doCheck = false;

```suggestion
  # has no tests
  doCheck = false;
```
