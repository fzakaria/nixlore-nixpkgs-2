From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entt: init at 3.5.2
Date: Thu, 29 Oct 2020 13:00:58 +0000
Message-ID: <102036.rc514239435@nixpkgs.nixlore.dev>
In-Reply-To: <102036.patch.5a17b0759e20@nixpkgs.nixlore.dev>
References: <102036@nixpkgs.nixlore.dev> <102036.patch.5a17b0759e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102036#discussion_r514239435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/entt/default.nix b/pkgs/development/libraries/entt/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  version = "3.5.2";
> +  src = fetchFromGitHub {
> +    owner = "skypjack";
> +    repo = "entt";
> +    rev = "v${version}";
> +    sha256 = "1p09p1wn8cbj17z83iyyy2498wy1gzyi2mmqi5i2cxglslbm6hy0";
> +  };
> +  buildInputs = [ cmake ];

```suggestion
  version = "3.5.2";

  src = fetchFromGitHub {
    owner = "skypjack";
    repo = "entt";
    rev = "v${version}";
    sha256 = "1p09p1wn8cbj17z83iyyy2498wy1gzyi2mmqi5i2cxglslbm6hy0";
  };

  nativeBuildInputs = [ cmake ];
```
