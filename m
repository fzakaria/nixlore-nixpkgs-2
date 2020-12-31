From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Thu, 31 Dec 2020 12:43:42 +0000
Message-ID: <107028.rc550475824@nixpkgs.nixlore.dev>
In-Reply-To: <107028.patch.90b522e0c693@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.patch.90b522e0c693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r550475824
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "0.3.11";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "VZhI1oJ2EDZGyz3iI6/KYvJq4BGafzR+rcSgHqlUDrA=";
> +  };
> +
> +  # Nose is required during build process, so can not use `testInputs`.

```suggestion
  # Nose is required during build process, so can not use `checkInputs`.
```
