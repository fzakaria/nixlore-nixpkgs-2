From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli: 2.44.1 -> 2.49.0
Date: Wed, 03 May 2023 12:56:21 +0000
Message-ID: <226727.rc1183649701@nixpkgs.nixlore.dev>
In-Reply-To: <226727.patch.07f1e43b3daa@nixpkgs.nixlore.dev>
References: <226727@nixpkgs.nixlore.dev> <226727.patch.07f1e43b3daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226727#discussion_r1183649701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    msrest
> +    msrestazure
> +  ];
> +
> +  # no tests included
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "azure.mgmt.appcontainers" ];

```suggestion
  pythonImportsCheck = [ "azure.common" "azure.mgmt.appcontainers" ];
```
