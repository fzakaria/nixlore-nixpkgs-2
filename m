From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.clickhouse-driver: init at 0.1.5
Date: Sun, 06 Dec 2020 04:22:20 +0000
Message-ID: <106039.rc536952134@nixpkgs.nixlore.dev>
In-Reply-To: <106039.patch.21d212d96e9b@nixpkgs.nixlore.dev>
References: <106039@nixpkgs.nixlore.dev> <106039.patch.21d212d96e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106039#discussion_r536952134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-cityhash/default.nix b/pkgs/development/python-modules/clickhouse-cityhash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0z8nl0ly2p1h6nygwxs6y40q8y424w40fkjv3jyf8vvcg4h7sdrg";
> +  };
> +
> +  propagatedBuildInputs = [ setuptools ];
> +
> +  doCheck = true;
> +  pythonImportTests = [ "clickhouse_cityhash" ];

```suggestion
  pythonImportsCheck = [ "clickhouse_cityhash" ];
```
