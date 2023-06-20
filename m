From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.requests-futures: 1.0.0 -> 1.0.1
Date: Tue, 20 Jun 2023 09:12:11 +0000
Message-ID: <238690.rc1234978333@nixpkgs.nixlore.dev>
In-Reply-To: <238690.patch.4b123e5bf319@nixpkgs.nixlore.dev>
References: <238690@nixpkgs.nixlore.dev> <238690.patch.4b123e5bf319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238690#discussion_r1234978333
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -1,24 +1,37 @@
> [...]
>  
> -  # tests are disabled because they require being online
> +  # Tests are disabled because they require being online
>    doCheck = false;
>  
> -  pythonImportsCheck = [ "requests_futures" ];
> +  pythonImportsCheck = [
> +    "requests_futures

```suggestion
    "requests_futures"
```
