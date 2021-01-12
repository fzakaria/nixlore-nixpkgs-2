From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xdg: 4.0.1 -> 5.0.1
Date: Tue, 12 Jan 2021 07:36:09 +0000
Message-ID: <109074.rc555564696@nixpkgs.nixlore.dev>
In-Reply-To: <109074.patch.f53646ccb657@nixpkgs.nixlore.dev>
References: <109074@nixpkgs.nixlore.dev> <109074.patch.f53646ccb657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109074#discussion_r555564696
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdg/default.nix b/pkgs/development/python-modules/xdg/default.nix
> @@ -14,7 +14,7 @@ buildPythonPackage rec {
>      owner = "srstevenson";
>      repo = pname;
>      rev = version;
> -    sha256 = "13kgnbwam6wmdbig0m98vmyjcqrp0j62nmfknb6prr33ns2nxbs2";
> +    sha256 = "sha256-WMY9Hs9SbErTp8hVBoCWTz4dLQhuzqTRpXFEyE7+woo=";
>    };
>  
>    nativeBuildInputs = [ poetry ];

Upstream switched to [`poetry-core`](https://github.com/srstevenson/xdg/releases/tag/5.0.1).

```suggestion
  nativeBuildInputs = [ poetry-core ];
```

Also, requires an update of [line 3](https://github.com/NixOS/nixpkgs/pull/109074/files#diff-d8f40ff218187282ffe449456775e5eb6145275e2b1dfa99ef5b377dce112334L3).
