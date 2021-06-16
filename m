From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.websocket-client: 0.58.0 -> 1.1.0
Date: Wed, 16 Jun 2021 14:40:41 +0000
Message-ID: <127099.rc652758412@nixpkgs.nixlore.dev>
In-Reply-To: <127099.patch.600d787b9b7b@nixpkgs.nixlore.dev>
References: <127099@nixpkgs.nixlore.dev> <127099.patch.600d787b9b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127099#discussion_r652758412
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/websocket-client/default.nix b/pkgs/development/python-modules/websocket-client/default.nix
> @@ -2,26 +2,23 @@
>  , backports_ssl_match_hostname
>  , buildPythonPackage
>  , fetchPypi
> -, isPy27
> +, pythonOlder
>  , pytestCheckHook
>  , six

```suggestion
```
