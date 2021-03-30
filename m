From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: init at 1.8.1
Date: Tue, 30 Mar 2021 15:29:57 +0000
Message-ID: <99608.rc604205748@nixpkgs.nixlore.dev>
In-Reply-To: <99608.patch.c7c2e2f54f8e@nixpkgs.nixlore.dev>
References: <99608@nixpkgs.nixlore.dev> <99608.patch.c7c2e2f54f8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99608#discussion_r604205748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mas/default.nix b/pkgs/os-specific/darwin/mas/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "1.8.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/mas-cli/mas/releases/download/v${version}/mas.pkg";
> +    sha256 = "W/wgg+ETeJPoZ7MoVGH2uJzQiZMLIy3n1JYKUloc3ZU=";
> +  };
> +
> +  buildInputs = [ libarchive p7zip ];

```suggestion
  nativeBuildInputs = [ libarchive p7zip ];
```
