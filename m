From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qdrant client update
Date: Fri, 08 Sep 2023 12:35:45 +0000
Message-ID: <254014.rc1319814598@nixpkgs.nixlore.dev>
In-Reply-To: <254014.rc1319803772@nixpkgs.nixlore.dev>
References: <254014@nixpkgs.nixlore.dev> <254014.rc1319803772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254014#discussion_r1319814598
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
> @@ -36,31 +39,29 @@ buildPythonPackage rec {
> [...]
> +
> +  pythonImportsCheck = [
> +    "qdrant_client"
>    ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    sphinx

lack of sleep, let me remove this.
