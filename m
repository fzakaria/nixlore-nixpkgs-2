From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jefferson: init at 0.4.2
Date: Thu, 23 Feb 2023 14:16:05 +0000
Message-ID: <217843.rc1115757766@nixpkgs.nixlore.dev>
In-Reply-To: <217843@nixpkgs.nixlore.dev>
References: <217843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217843#discussion_r1115757766
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jefferson/default.nix b/pkgs/development/python-modules/jefferson/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-AUFOA3RuDQ57kt8WPQ4BQ/332n1dBvCvyD08PeX8+KI=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python-lzo
> +    cstruct
> +  ];

For 0.4.2 the requirements would change to:

```suggestion
  propagatedBuildInputs = [
    click
    cstruct
    python-lzo
 ];
 nativeBuildInputs = [ poetry-core ];
```
