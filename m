From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: websocket_client -> websocket-client
Date: Tue, 15 Jun 2021 15:35:52 +0000
Message-ID: <126940.rc651913532@nixpkgs.nixlore.dev>
In-Reply-To: <126940.patch.7b4d273d3cf9@nixpkgs.nixlore.dev>
References: <126940@nixpkgs.nixlore.dev> <126940.patch.7b4d273d3cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126940#discussion_r651913532
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -499,11 +499,11 @@ let
> [...]
>  
> -      websocket_client = super.websocket_client.overridePythonAttrs(oldAttrs: rec {
> +      websocket-client = super.websocket-client.overridePythonAttrs(oldAttrs: rec {
>          version = "0.56.0";
>  
>          src = super.fetchPypi {
> -          inherit (oldAttrs) pname;
> +          pname = "websocket_client";

```suggestion
```
