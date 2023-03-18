From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Sat, 18 Mar 2023 02:52:16 +0000
Message-ID: <221699.rc1140905798@nixpkgs.nixlore.dev>
In-Reply-To: <221699@nixpkgs.nixlore.dev>
References: <221699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221699#discussion_r1140905798
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlcmd/default.nix b/pkgs/development/tools/database/sqlcmd/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "go-sqlcmd";
> +    owner = "microsoft";
> +    rev = "v${version}";
> +    sha256 = "sha256-1CdZVh7pbupCNOE1ydgYEqX4rYo2LRddlNRNf0QjlN0=";
> +  };
> +
> +  vendorSha256 = "sha256-/51qs7ACE9UmyE59Tsto+Xm240H6IUL8eNKfLgb5LUE=";
> +

```suggestion
  vendorSha256 = "sha256-6JfxKzYAjSQ9JFuFGDUZ0ALS1D7f2LK3bP0Fbl2ivo0=";
  proxyVendor = true;
```
