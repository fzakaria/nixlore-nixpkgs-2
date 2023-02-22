From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openloco: init at 23.02
Date: Wed, 22 Feb 2023 00:59:18 +0000
Message-ID: <217559.rc1113719065@nixpkgs.nixlore.dev>
In-Reply-To: <217559.patch.0f74c6432279@nixpkgs.nixlore.dev>
References: <217559@nixpkgs.nixlore.dev> <217559.patch.0f74c6432279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217559#discussion_r1113719065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/span-lite/default.nix b/pkgs/development/libraries/span-lite/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "martinmoene";
> +    repo = "span-lite";
> +    rev = "v${version}";
> +    hash = "sha256-WfoyyPLBqXSGGATWN/wny6P++3aCmQMOMLCARhB+R3c=";
> +  };
> +
> +  nativeBuildInputs = [cmake];

```suggestion
  nativeBuildInputs = [
    cmake
  ];
```
