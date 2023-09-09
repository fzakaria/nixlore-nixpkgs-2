From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachier: init at 2.2.1
Date: Sat, 09 Sep 2023 17:16:42 +0000
Message-ID: <254252.rc1320611854@nixpkgs.nixlore.dev>
In-Reply-To: <254252.patch.d13e942758a6@nixpkgs.nixlore.dev>
References: <254252@nixpkgs.nixlore.dev> <254252.patch.d13e942758a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254252#discussion_r1320611854
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymongo-inmemory/default.nix b/pkgs/development/python-modules/pymongo-inmemory/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "pymongo_inmemory"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/kaizendorks/pymongo_inmemory/tree/master";

```suggestion
    homepage = "https://github.com/kaizendorks/pymongo_inmemory";
```
