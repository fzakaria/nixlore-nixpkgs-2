From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Sun, 21 Mar 2021 04:25:39 +0000
Message-ID: <117096.rc598218685@nixpkgs.nixlore.dev>
In-Reply-To: <117096.patch.fc841ef77343@nixpkgs.nixlore.dev>
References: <117096@nixpkgs.nixlore.dev> <117096.patch.fc841ef77343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117096#discussion_r598218685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "http://vollkorn-typeface.com/download/vollkorn-4-105.zip";
> +    sha256 = "1f4bvaj38gs7msihn6vpvnd0zhnkv966l3sh63dsn2dh00dgsvm0";
> +    stripRoot = false;
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

```suggestion
```

overwriting phases is not allowed.
