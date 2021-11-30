From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iina: init at 1.2.0
Date: Tue, 30 Nov 2021 18:45:57 +0000
Message-ID: <147532.rc759565466@nixpkgs.nixlore.dev>
In-Reply-To: <147532.patch.ddbcb09c23b3@nixpkgs.nixlore.dev>
References: <147532@nixpkgs.nixlore.dev> <147532.patch.ddbcb09c23b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147532#discussion_r759565466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/iina/default.nix b/pkgs/applications/video/iina/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "1.2.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/iina/iina/releases/download/v${version}/IINA.v${version}.dmg";
> +    sha256 = "sha256-kbh+gAVfCXoct6jJGXnetTAzFfIGdVLL5zh/SL/EJzY=";
> +  };
> +
> +  buildInputs = [ undmg ];

```suggestion
  nativeBuildInputs = [ undmg ];
```
