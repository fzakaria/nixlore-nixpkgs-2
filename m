From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.celery: 5.1.2 -> 5.2.0
Date: Tue, 16 Nov 2021 14:54:42 +0000
Message-ID: <146249.rc750355095@nixpkgs.nixlore.dev>
In-Reply-To: <146249.patch.effbe4285fcd@nixpkgs.nixlore.dev>
References: <146249@nixpkgs.nixlore.dev> <146249.patch.effbe4285fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146249#discussion_r750355095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
> @@ -5,11 +5,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "8d9a3de9162965e97f8e8cc584c67aad83b3f7a267584fa47701ed11c3e0d4b0";
> +    sha256 = "4d858a8fe53c07a9f0cbf8cf1da28e8abe5464d0aba5713bf83908e74277734b";
>    };
>  
>    # click  is only used for the repl, in most cases this shouldn't impact

```suggestion
  # click is only used for the repl, in most cases this shouldn't impact
```
