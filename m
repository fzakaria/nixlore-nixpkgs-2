From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remake: 4.1 -> 4.3
Date: Mon, 19 Apr 2021 17:27:40 +0000
Message-ID: <119737.rc616040466@nixpkgs.nixlore.dev>
In-Reply-To: <119737.patch.42f339e2143d@nixpkgs.nixlore.dev>
References: <119737@nixpkgs.nixlore.dev> <119737.patch.42f339e2143d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119737#discussion_r616040466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/remake/default.nix b/pkgs/development/tools/build-managers/remake/default.nix
> @@ -1,27 +1,42 @@
> [...]
> +, fetchurl
> +, pkg-config
> +, readline
> +, guileSupport ? false
> +, guile ? null
> +}:
> +
> +assert guileSupport -> guile != null;

```suggestion
, guile
}:
```
