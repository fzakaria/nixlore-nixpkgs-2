From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresml: init at 2.5.1
Date: Sun, 23 Apr 2023 20:23:00 +0000
Message-ID: <227858.rc1174638306@nixpkgs.nixlore.dev>
In-Reply-To: <227858.patch.54ce8000fd3d@nixpkgs.nixlore.dev>
References: <227858@nixpkgs.nixlore.dev> <227858.patch.54ce8000fd3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227858#discussion_r1174638306
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgml/default.nix b/pkgs/servers/sql/postgresql/ext/pgml/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = [
> +    python3
> +    pkg-config
> +    cmake
> +  ];
> +
> +  # Needed to get openssl-sys to use pkg-config.
> +  OPENSSL_NO_VENDOR = 1;

```suggestion
  env.OPENSSL_NO_VENDOR = "1";
```
