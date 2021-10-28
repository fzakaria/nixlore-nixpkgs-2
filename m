From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.yq: remove, move to yq package
Date: Thu, 28 Oct 2021 14:03:28 +0000
Message-ID: <143366.rc738425366@nixpkgs.nixlore.dev>
In-Reply-To: <143366.patch.4dc3596fd172@nixpkgs.nixlore.dev>
References: <143366@nixpkgs.nixlore.dev> <143366.patch.4dc3596fd172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143366#discussion_r738425366
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -45,7 +45,11 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "yq" ];
>  
> -  passthru.tests = { inherit (nixosTests) yq; };
> +  # Small smoke test, used to be a whole NixOS test which was overkill

```suggestion
  # Small smoke test
```

If this comment needs to exist I don't think the NixOS VM part is useful
